.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN10CSkidmarks6RenderEv:near
extern _ZN10CSpecialFX6RenderEv:near
extern _ZN11CTheScripts21RenderAllSearchLightsEv:near
extern _ZN11CTheScripts26NumberOfScriptSearchLightsE:byte
extern _ZN11CWaterLevel14RenderWaterFogEv:near
extern _ZN12CPointLights15RenderFogEffectEv:near
extern _ZN12CPostEffects6RenderEv:near
extern _ZN13CMovingThings6RenderEv:near
extern _ZN13CWaterCannons6RenderEv:near
extern _ZN14CWeaponEffects6RenderEv:near
extern _ZN17CVehicleRecording6RenderEv:near
extern _ZN18CVisibilityPlugins27RenderReallyDrawLastObjectsEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4Fx_c6RenderEP8RwCamerah:near
extern _ZN5CHeli19Pre_SearchLightConeEv:near
extern _ZN5CHeli20NumberOfSearchLightsE:byte
extern _ZN5CHeli20Post_SearchLightConeEv:near
extern _ZN5CHeli25RenderAllHeliSearchLightsEv:near
extern _ZN6CBirds6RenderEv:near
extern _ZN6CGlass6RenderEv:near
extern _ZN6CRopes6RenderEv:near
extern _ZN7CClouds15MovingFogRenderEv:near
extern _ZN7CClouds22VolumetricCloudsRenderEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN8CCoronas6RenderEv:near
extern _ZN9CRenderer24RenderFirstPersonVehicleEv:near
extern _ZNK10CPlayerPed30DrawTriangleForMouseRecruitPedEv:near
extern g_fx:byte
extern unk_b6f97c:byte
public _Z13RenderEffectsv
public loc_53e1cc
public loc_53e1e0
public loc_53e213
.text segment byte public use32 'CODE'
_Z13RenderEffectsv:
call near ptr _ZN6CBirds6RenderEv
call near ptr _ZN10CSkidmarks6RenderEv
call near ptr _ZN6CRopes6RenderEv
call near ptr _ZN6CGlass6RenderEv
call near ptr _ZN13CMovingThings6RenderEv
call near ptr _ZN18CVisibilityPlugins27RenderReallyDrawLastObjectsEv
call near ptr _ZN8CCoronas6RenderEv
mov eax, dword ptr ds:[unk_b6f97c]
push 0
push eax
mov ecx, offset g_fx
call near ptr _ZN4Fx_c6RenderEP8RwCamerah
call near ptr _ZN13CWaterCannons6RenderEv
call near ptr _ZN11CWaterLevel14RenderWaterFogEv
call near ptr _ZN7CClouds15MovingFogRenderEv
call near ptr _ZN7CClouds22VolumetricCloudsRenderEv
mov eax, dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE]
test eax, eax
jne short loc_53e1cc
cmp word ptr ds:[_ZN11CTheScripts26NumberOfScriptSearchLightsE], 0
je short loc_53e1e0
loc_53e1cc:
call near ptr _ZN5CHeli19Pre_SearchLightConeEv
call near ptr _ZN5CHeli25RenderAllHeliSearchLightsEv
call near ptr _ZN11CTheScripts21RenderAllSearchLightsEv
call near ptr _ZN5CHeli20Post_SearchLightConeEv
loc_53e1e0:
call near ptr _ZN14CWeaponEffects6RenderEv
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_53e213
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 010Eh], 0
jne short loc_53e213
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZNK10CPlayerPed30DrawTriangleForMouseRecruitPedEv
loc_53e213:
call near ptr _ZN10CSpecialFX6RenderEv
call near ptr _ZN17CVehicleRecording6RenderEv
call near ptr _ZN12CPointLights15RenderFogEffectEv
call near ptr _ZN9CRenderer24RenderFirstPersonVehicleEv
jmp near ptr _ZN12CPostEffects6RenderEv
db 090h,090h,090h,090h
.text ends
end
