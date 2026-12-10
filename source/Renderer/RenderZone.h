// a tracy zone over a pass, with vulkan also its gpu time
#pragma once

#ifdef RW_VULKAN
typedef rw::vk::ProfileZone CRenderZone;
#else
class CRenderZone
{
public:
    explicit CRenderZone(const char*) {}
};
#endif
