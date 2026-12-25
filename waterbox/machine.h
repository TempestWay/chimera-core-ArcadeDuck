/* ArcadeDuck guest ABI, implemented by cinterface.cpp. */
#ifndef CHIMERA_MACHINE_H
#define CHIMERA_MACHINE_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct ChimeraMachine
{
	const char* (*GetLoadError)(void);
	int (*Init)(void);
	void (*SetButton)(int32_t index, int32_t state);
	int (*IsButtonActive)(int32_t index);
	int (*IsAxisActive)(int32_t index);
	void (*SetAxis)(int32_t index, int32_t value);
	void (*FrameAdvance)(uint64_t packed);
	void (*StateLoaded)(void);
	void (*StateSaving)(void);
	void (*SetGpuBridge)(uint64_t addr); /* null in a core with no OpenGL */
	void (*SetVulkanBridge)(uint64_t addr); /* null in a core with no Vulkan */
	uint64_t (*MachineDigest)(void);
	void (*SetRenderingEnabled)(int on);
	uint32_t* (*GetVideoBgra)(void);
	int (*GetVideoWidth)(void);
	int (*GetVideoHeight)(void);
	int16_t* (*GetAudio)(void);
	int (*GetAudioSampleCount)(void);
	int (*GetVsyncNumerator)(void);
	int (*GetVsyncDenominator)(void);
	int (*InputWasRead)(void);
	int (*GetMemoryDomainCount)(void);
	const char* (*GetMemoryDomainName)(int which);
	uint8_t* (*GetMemoryDomainPtr)(int which);
	int64_t (*GetMemoryDomainSize)(int which);
	int (*GetMemoryDomainWritable)(int which);
	int32_t (*GetSaveDataFileCount)(void);
	const char* (*GetSaveDataFileName)(int32_t i);
	int64_t (*GetSaveDataFileSize)(int32_t i);
	const uint8_t* (*GetSaveDataFileBuffer)(int32_t i);
	int32_t (*GetDriveCount)(void);
	const char* (*GetDriveName)(int32_t i);
	int32_t (*GetDriveLight)(int32_t i);
	int32_t (*GetDriveMediaCount)(int32_t i);
	const char* (*GetDriveMediaName)(int32_t i, int32_t n);
	int32_t (*GetDriveMediaSelected)(int32_t i);
	int32_t (*GetDriveMediaInserted)(int32_t i);
} ChimeraMachine;

extern const ChimeraMachine chimera_machine_arcade;

#ifdef __cplusplus
}
#endif

#endif
