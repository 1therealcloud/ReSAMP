// a layer of volumetric clouds (vulkan): marched through at half resolution over the sky before the scene is drawn,
// covering more of it the cloudier the weather, lit by the sun or the moon and the sky's colours, drifting with the
// wind. They replace the low cloud sprites, the fluffy clouds and the volumetric cloud sprites
#pragma once

// the Volumetric Clouds setting is on and the device can
bool IsCloudLayerEnabled();
// after the sky, in the main camera's pass only
void CloudLayerRender();
// how much of the sun gets through the layer as last drawn, 1 without it
float CloudLayerSunVisibility();
