// Upstream's resource files, by the names it asks for them under.
// The bytes are in resources.S.

#include "common/types.h"

#include <cstddef>
#include <string_view>

extern "C" {
extern const u8 chimera_res_arcadedb[];
extern const u8 chimera_res_arcadedb_end[];
}

const u8* ChimeraResource(std::string_view filename, size_t* size)
{
  if (filename == "arcadedb.yaml")
  {
    *size = static_cast<size_t>(chimera_res_arcadedb_end - chimera_res_arcadedb);
    return chimera_res_arcadedb;
  }

  // discdb.yaml (track hashes, for verifying a dump against Redump) and
  // chtdb.txt (a library of cheat codes) are not the machine's.
  *size = 0;
  return nullptr;
}
