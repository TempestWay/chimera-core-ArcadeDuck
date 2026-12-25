#!/bin/sh
set -eu
here="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$here/.." && pwd)"

# <submodule, relative> <patch directory, relative>
apply_series() {
sub="$1"
series="$root/$2"
tree="$root/$sub"
if [ "$(git -C "$tree" rev-parse --show-toplevel 2>/dev/null)" != "$(cd "$tree" 2>/dev/null && pwd -P)" ]; then
	echo "$sub is not checked out; run:" >&2
	echo "  git -C $root submodule update --init $sub" >&2
	exit 1
fi

scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT

# every file the series touches (a created or deleted file has /dev/null on one side)
cat "$series"/*.patch | sed -n 's#^--- a/##p; s#^+++ b/##p' | sort -u > "$scratch/touched"

# the scratch copy: those files as HEAD has them (one the series creates is absent)
mkdir "$scratch/tree"
while IFS= read -r f; do
	if git -C "$tree" cat-file -e "HEAD:$f" 2>/dev/null; then
		mkdir -p "$scratch/tree/$(dirname "$f")"
		git -C "$tree" show "HEAD:$f" > "$scratch/tree/$f"
		# the mode travels too, or git apply remarks on every executable file
		case "$(git -C "$tree" ls-tree HEAD -- "$f")" in 100755*) chmod +x "$scratch/tree/$f" ;; esac
	fi
done < "$scratch/touched"

# pristine: the working tree still has HEAD's version of every touched file
pristine=1
while IFS= read -r f; do
	if [ -e "$scratch/tree/$f" ]; then
		cmp -s "$scratch/tree/$f" "$tree/$f" || { pristine=0; break; }
	elif [ -e "$tree/$f" ]; then
		pristine=0; break
	fi
done < "$scratch/touched"

# The series is tried on the scratch copy FIRST, whichever state the tree is in:
# a series that does not apply in order must be found out here, and not half
# way through applying it to the real tree.
for p in "$series"/*.patch; do
	(cd "$scratch/tree" && git apply "$p") || {
		echo "the series does not apply to the submodule's HEAD at $(basename "$p") - was the submodule moved without rebasing the patches?" >&2
		exit 1
	}
done


if [ "$pristine" -eq 1 ]; then
	for p in "$series"/*.patch; do
		git -C "$tree" apply "$p"
		echo "applied: $sub $(basename "$p")"
	done
	rm -rf "$scratch"
	return 0
fi

# not pristine: it must then be EXACTLY what the whole series leaves behind
wrong=0
while IFS= read -r f; do
	if [ -e "$scratch/tree/$f" ]; then
		cmp -s "$scratch/tree/$f" "$tree/$f" 2>/dev/null || { echo "not as the series leaves it: $f" >&2; wrong=1; }
	elif [ -e "$tree/$f" ]; then
		echo "the series deletes this, and it is there: $f" >&2; wrong=1
	fi
done < "$scratch/touched"

if [ "$wrong" -ne 0 ]; then
	echo "$sub is partly patched. To start again from the submodule's HEAD:" >&2
	echo "  git -C $sub reset --hard && git -C $sub clean -fd && waterbox/apply-patches.sh" >&2
	echo "(that discards edits made in the tree - turn them into a patch first)" >&2
	exit 1
fi
rm -rf "$scratch"
echo "already applied: $sub, all $(ls "$series"/*.patch | wc -l) patches"
}

apply_series extern/arcadeduck patches-arcade
