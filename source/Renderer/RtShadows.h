// ray traced sun shadows and ambient occlusion (vulkan, with the device's ray queries): every frame the casters around
// the camera go into librw's acceleration structure, and after the opaque scene rays towards the sun and short ones
// around darken the screen where the stencil shadows did. They replace the stencil, real-time and blob shadows
#pragma once

// true when the sun's shadows are ray traced, the old shadows aren't stored or drawn then
bool AreRtShadowsEnabled();

#ifdef RW_VULKAN
// the frame's casters and sun, after the peds' bones are set (CRenderer::PreRender) and before the scene is drawn
void RtShadowsBuild();
#endif

// darkens the shadowed and occluded pixels, after the opaque scene where the stencil shadows are drawn. nothing when
// the water has done it. without ray tracing the ambient occlusion is screen space
void RtShadowsRender();

// around the water's surface: it writes depth for the shadows, which then go on it, and what's under it is drawn
// after as before. false when there are no shadows to draw
bool RtShadowsBeginWater();
void RtShadowsEndWater();
