.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern Scene:byte
extern _RwEngineInstance:byte
extern _Z12DefinedStatev:near
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z16RpWorldAddCameraP7RpWorldP8RwCamera:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RpWorldRemoveCameraP7RpWorldP8RwCamera:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _Z23RwCameraSetFarClipPlaneP8RwCameraf:near
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern _ZN10CSkidmarks6RenderEv:near
extern _ZN10CSpecialFX6RenderEv:near
extern _ZN11CTheScripts21RenderAllSearchLightsEv:near
extern _ZN11CTheScripts26NumberOfScriptSearchLightsE:byte
extern _ZN11CWaterLevel11RenderWaterEv:near
extern _ZN12CPointLights15RenderFogEffectEv:near
extern _ZN13CMovingThings19Render_BeforeCloudsEv:near
extern _ZN13CMovingThings6RenderEv:near
extern _ZN13CWaterCannons6RenderEv:near
extern _ZN14CWeaponEffects6RenderEv:near
extern _ZN17CVehicleRecording6RenderEv:near
extern _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera:near
extern _ZN4Fx_c6RenderEP8RwCamerah:near
extern _ZN5CDraw20CalculateAspectRatioEv:near
extern _ZN5CHeli19Pre_SearchLightConeEv:near
extern _ZN5CHeli20NumberOfSearchLightsE:byte
extern _ZN5CHeli20Post_SearchLightConeEv:near
extern _ZN5CHeli25RenderAllHeliSearchLightsEv:near
extern _ZN6CBirds6RenderEv:near
extern _ZN6CGlass6RenderEv:near
extern _ZN6CRopes6RenderEv:near
extern _ZN7CClouds6RenderEv:near
extern _ZN7CSprite16CalcHorizonCoorsEv:near
extern _ZN8CCoronas17RenderReflectionsEv:near
extern _ZN8CMirrors20bRenderingReflectionE:byte
extern _ZN8CShadows19RenderStaticShadowsEb:near
extern _ZN8CShadows19RenderStoredShadowsEb:near
extern _ZN8CShadows19UpdateStaticShadowsEv:near
extern _ZN9CRenderer11RenderRoadsEv:near
extern _ZN9CRenderer24RenderEverythingBarRoadsEv:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBAS5_S5_S5_:near
extern fZero:byte
extern gHorZ:byte
extern g_fx:byte
extern unk_858b90:byte
extern unk_858c84:byte
extern unk_8cd4d4:byte
extern unk_8cd4d8:byte
extern unk_b6f081:byte
extern unk_b6f334:byte
extern unk_b6f97c:byte
extern unk_b72ca0:byte
extern unk_b72ca1:byte
extern unk_b72ca2:byte
extern unk_b72ca3:byte
extern unk_b72ca4:byte
extern unk_b72ca5:byte
extern unk_b72ca6:byte
extern unk_b72ca7:byte
extern unk_b7c4c4:byte
extern unk_b7c4c6:byte
extern unk_b7c4c8:byte
extern unk_b7c4ca:byte
extern unk_b7c4cc:byte
extern unk_b7c4ce:byte
extern unk_b7c4f0:byte
extern unk_b7c4f4:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _Z17NewTileRendererCBP8RwCameraiiPv
public loc_53da4c
public loc_53dae5
public loc_53db5f
public loc_53db61
public loc_53db9d
public loc_53dc0a
public loc_53dc0c
public loc_53dc31
public loc_53dc71
public loc_53dd86
public loc_53dd88
public loc_53ddf7
public loc_53de4d
public loc_53de61
.text segment byte public use32 'CODE'
_Z17NewTileRendererCBP8RwCameraiiPv:
sub esp, 018h
push ebx
push esi
mov esi, dword ptr ds:[Camera]
push edi
mov edi, dword ptr [esp + 028h]
mov dword ptr ds:[Camera], edi
call near ptr _ZN5CDraw20CalculateAspectRatioEv
fstp st(0)
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr ds:[Scene]
push eax
push ecx
call near ptr _Z16RpWorldAddCameraP7RpWorldP8RwCamera
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _ZN18CVisibilityPlugins19SetRenderWareCameraEP8RwCamera
mov eax, dword ptr ds:[Camera]
push 6
push offset unk_b72ca0
push eax
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
mov ecx, dword ptr ds:[Camera]
push ecx
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
add esp, 01Ch
call near ptr _ZN7CSprite16CalcHorizonCoorsEv
fstp dword ptr ds:[gHorZ]
fld dword ptr ds:[fZero]
mov bl, 0FFh
fld dword ptr ds:[gHorZ]
mov byte ptr ds:[unk_b72ca7], bl
fcomp st(1)
mov byte ptr ds:[unk_b72ca3], bl
fnstsw ax
test ah, 5
jp short loc_53da4c
mov dl, byte ptr ds:[unk_b7c4ce]
fst dword ptr [esp + 014h]
mov al, byte ptr ds:[unk_b7c4ca]
fstp dword ptr [esp + 020h]
fild dword ptr ds:[unk_c17044]
mov cl, byte ptr ds:[unk_b7c4cc]
push offset unk_b72ca0
push offset unk_b72ca0
fstp dword ptr [esp + 024h]
fild dword ptr ds:[unk_c17048]
push offset unk_b72ca4
mov byte ptr ds:[unk_b72ca2], dl
mov byte ptr ds:[unk_b72ca6], dl
lea edx, [esp + 020h]
push offset unk_b72ca4
fstp dword ptr [esp + 028h]
push edx
mov byte ptr ds:[unk_b72ca0], al
mov byte ptr ds:[unk_b72ca1], cl
mov byte ptr ds:[unk_b72ca4], al
mov byte ptr ds:[unk_b72ca5], cl
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBAS5_S5_S5_
jmp near ptr loc_53dc71
loc_53da4c:
fild dword ptr ds:[unk_c17048]
fcomp dword ptr ds:[gHorZ]
fnstsw ax
test ah, 5
jp near ptr loc_53dae5
mov cl, byte ptr ds:[unk_b7c4c6]
fst dword ptr [esp + 014h]
mov al, byte ptr ds:[unk_b7c4c4]
fstp dword ptr [esp + 020h]
mov dl, byte ptr ds:[unk_b7c4c8]
fild dword ptr ds:[unk_c17044]
push offset unk_b72ca0
mov byte ptr ds:[unk_b72ca1], cl
mov cl, byte ptr ds:[unk_b7c4cc]
push offset unk_b72ca0
mov byte ptr ds:[unk_b72ca0], al
mov al, byte ptr ds:[unk_b7c4ca]
push offset unk_b72ca4
mov byte ptr ds:[unk_b72ca5], cl
mov byte ptr ds:[unk_b72ca2], dl
mov dl, byte ptr ds:[unk_b7c4ce]
mov byte ptr ds:[unk_b72ca4], al
mov eax, dword ptr ds:[gHorZ]
lea ecx, [esp + 020h]
push offset unk_b72ca4
fstp dword ptr [esp + 02Ch]
push ecx
mov byte ptr ds:[unk_b72ca6], dl
mov dword ptr [esp + 02Ch], eax
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBAS5_S5_S5_
jmp near ptr loc_53dc71
loc_53dae5:
cmp dword ptr [esp + 030h], 1
jne near ptr loc_53db9d
mov al, byte ptr ds:[unk_b7c4c6]
fstp st(0)
fld dword ptr ds:[gHorZ]
mov dl, byte ptr ds:[unk_b7c4c4]
fadd dword ptr ds:[unk_858b90]
mov cl, byte ptr ds:[unk_b7c4c8]
mov byte ptr ds:[unk_b72ca1], al
mov al, byte ptr ds:[unk_b7c4cc]
fstp dword ptr [esp + 028h]
mov byte ptr ds:[unk_b72ca5], al
fild dword ptr ds:[unk_c17044]
mov byte ptr ds:[unk_b72ca0], dl
fld dword ptr [esp + 028h]
mov dl, byte ptr ds:[unk_b7c4ca]
mov byte ptr ds:[unk_b72ca2], cl
mov cl, byte ptr ds:[unk_b7c4ce]
fcomp st(1)
mov byte ptr ds:[unk_b72ca4], dl
mov byte ptr ds:[unk_b72ca6], cl
fnstsw ax
test ah, 5
jp short loc_53db5f
fld dword ptr [esp + 028h]
jmp short loc_53db61
loc_53db5f:
fld st(0)
loc_53db61:
mov edx, dword ptr ds:[unk_c17048]
push offset unk_b72ca0
neg edx
mov dword ptr [esp + 02Ch], edx
fild dword ptr [esp + 02Ch]
push offset unk_b72ca0
push offset unk_b72ca4
push offset unk_b72ca4
fstp dword ptr [esp + 030h]
lea eax, [esp + 024h]
fxch st(1)
mov dword ptr [esp + 024h], 0
push eax
jmp near ptr loc_53dc31
loc_53db9d:
fld dword ptr ds:[gHorZ]
mov al, byte ptr ds:[unk_b7c4c8]
fadd dword ptr ds:[unk_858b90]
mov cl, byte ptr ds:[unk_b7c4c4]
mov dl, byte ptr ds:[unk_b7c4c6]
mov byte ptr ds:[unk_b72ca2], al
mov al, byte ptr ds:[unk_b7c4ce]
fstp dword ptr [esp + 028h]
fild dword ptr ds:[unk_c17044]
mov byte ptr ds:[unk_b72ca6], al
fld dword ptr [esp + 028h]
mov byte ptr ds:[unk_b72ca0], cl
mov cl, byte ptr ds:[unk_b7c4ca]
fcomp st(1)
mov byte ptr ds:[unk_b72ca1], dl
mov dl, byte ptr ds:[unk_b7c4cc]
mov byte ptr ds:[unk_b72ca4], cl
mov byte ptr ds:[unk_b72ca5], dl
fnstsw ax
test ah, 5
jp short loc_53dc0a
fld dword ptr [esp + 028h]
jmp short loc_53dc0c
loc_53dc0a:
fld st(0)
loc_53dc0c:
push offset unk_b72ca0
fld st(2)
push offset unk_b72ca0
fstp dword ptr [esp + 01Ch]
push offset unk_b72ca4
fxch st(2)
push offset unk_b72ca4
fstp dword ptr [esp + 030h]
lea ecx, [esp + 024h]
push ecx
loc_53dc31:
fstp dword ptr [esp + 030h]
fstp dword ptr [esp + 02Ch]
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBAS5_S5_S5_
mov al, byte ptr ds:[unk_b7c4ca]
mov cl, byte ptr ds:[unk_b7c4cc]
mov dl, byte ptr ds:[unk_b7c4ce]
mov byte ptr ds:[unk_b72ca0], al
mov byte ptr ds:[unk_b72ca1], cl
mov byte ptr ds:[unk_b72ca2], dl
mov byte ptr ds:[unk_b72ca4], al
mov byte ptr ds:[unk_b72ca5], cl
mov byte ptr ds:[unk_b72ca6], dl
loc_53dc71:
add esp, 014h
call near ptr _Z12DefinedStatev
mov edx, dword ptr ds:[unk_b7c4f0]
mov eax, dword ptr ds:[Camera]
push edx
push eax
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
fld dword ptr ds:[unk_b7c4f4]
mov ecx, dword ptr ds:[Camera]
fstp dword ptr [ecx + 088h]
call near ptr _ZN13CMovingThings19Render_BeforeCloudsEv
call near ptr _ZN7CClouds6RenderEv
call near ptr _ZN9CRenderer11RenderRoadsEv
call near ptr _ZN8CCoronas17RenderReflectionsEv
call near ptr _Z12DefinedStatev
mov edx, dword ptr ds:[unk_b7c4f0]
mov eax, dword ptr ds:[Camera]
push edx
push eax
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
fld dword ptr ds:[unk_b7c4f4]
mov ecx, dword ptr ds:[Camera]
fstp dword ptr [ecx + 088h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 010h
call dword ptr [eax + 020h]
movzx ecx, word ptr ds:[unk_b7c4ca]
movzx edx, word ptr ds:[unk_b7c4cc]
movzx eax, word ptr ds:[unk_b7c4ce]
or ecx, 0FFFFFF00h
shl ecx, 8
or ecx, edx
shl ecx, 8
or ecx, eax
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0Fh
call dword ptr [ecx + 020h]
add esp, 028h
call near ptr _ZN9CRenderer24RenderEverythingBarRoadsEv
call near ptr _Z12DefinedStatev
call near ptr _ZN11CWaterLevel11RenderWaterEv
fld dword ptr ds:[unk_8cd4d8]
fmul dword ptr ds:[unk_8cd4d4]
movzx edx, byte ptr ds:[unk_b6f081]
mov ecx, dword ptr ds:[Camera]
imul edx, edx, 0238h
fld dword ptr [ecx + 080h]
fstp dword ptr [esp + 028h]
fld dword ptr [ecx + 084h]
fstp dword ptr [esp + 0Ch]
fld dword ptr [edx + unk_b6f334]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_53dd86
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_53dd88
loc_53dd86:
fchs
loc_53dd88:
fld st(1)
push ecx
fmul dword ptr ds:[unk_858c84]
fsub st(0), st(2)
fmul st(0), st(1)
fadd st(0), st(2)
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 02Ch]
fmulp st(1), st(0)
fstp dword ptr [esp + 014h]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp]
push ecx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 014h]
mov eax, dword ptr ds:[Camera]
add esp, 4
fstp dword ptr [esp]
push eax
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
add esp, 8
call near ptr _ZN8CShadows19UpdateStaticShadowsEv
mov al, byte ptr ds:[_ZN8CMirrors20bRenderingReflectionE]
test al, al
jne short loc_53ddf7
call near ptr _ZN8CShadows19RenderStaticShadowsEb
mov al, byte ptr ds:[_ZN8CMirrors20bRenderingReflectionE]
test al, al
jne short loc_53ddf7
call near ptr _ZN8CShadows19RenderStoredShadowsEb
loc_53ddf7:
mov ecx, dword ptr [esp + 028h]
mov edx, dword ptr ds:[Camera]
push ecx
push edx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[Camera]
push eax
push ecx
call near ptr _Z23RwCameraSetFarClipPlaneP8RwCameraf
add esp, 010h
call near ptr _ZN6CBirds6RenderEv
call near ptr _ZN6CGlass6RenderEv
call near ptr _ZN13CWaterCannons6RenderEv
call near ptr _ZN10CSpecialFX6RenderEv
call near ptr _ZN6CRopes6RenderEv
call near ptr _ZN17CVehicleRecording6RenderEv
mov eax, dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE]
test eax, eax
jne short loc_53de4d
cmp word ptr ds:[_ZN11CTheScripts26NumberOfScriptSearchLightsE], 0
je short loc_53de61
loc_53de4d:
call near ptr _ZN5CHeli19Pre_SearchLightConeEv
call near ptr _ZN5CHeli25RenderAllHeliSearchLightsEv
call near ptr _ZN11CTheScripts21RenderAllSearchLightsEv
call near ptr _ZN5CHeli20Post_SearchLightConeEv
loc_53de61:
call near ptr _ZN10CSkidmarks6RenderEv
call near ptr _ZN14CWeaponEffects6RenderEv
call near ptr _ZN12CPointLights15RenderFogEffectEv
call near ptr _ZN13CMovingThings6RenderEv
mov edx, dword ptr ds:[unk_b6f97c]
push 0
push edx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c6RenderEP8RwCamerah
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr ds:[Camera]
mov edx, dword ptr ds:[Scene]
push ecx
push edx
call near ptr _Z19RpWorldRemoveCameraP7RpWorldP8RwCamera
add esp, 0Ch
mov eax, edi
pop edi
mov dword ptr ds:[Camera], esi
pop esi
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
