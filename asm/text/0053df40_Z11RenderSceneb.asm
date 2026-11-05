.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _RwEngineInstance:byte
extern _Z17DoRWRenderHorizonv:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern _ZN11CWaterLevel11RenderWaterEv:near
extern _ZN13CMovingThings19Render_BeforeCloudsEv:near
extern _ZN14BreakManager_c6RenderEh:near
extern _ZN7CClouds22RenderBottomFromHeightEv:near
extern _ZN7CClouds6RenderEv:near
extern _ZN8CCoronas17RenderReflectionsEv:near
extern _ZN8CCoronas19RenderSunReflectionEv:near
extern _ZN8CMirrors20bRenderingReflectionE:byte
extern _ZN8CShadows19RenderStaticShadowsEb:near
extern _ZN8CShadows19RenderStoredShadowsEb:near
extern _ZN8CShadows19UpdateStaticShadowsEv:near
extern _ZN8CWeather14UnderWaternessE:byte
extern _ZN8CWeather17RenderRainStreaksEv:near
extern _ZN9CPlantMgr6RenderEv:near
extern _ZN9CRenderer11RenderRoadsEv:near
extern _ZN9CRenderer22RenderFadingInEntitiesEv:near
extern _ZN9CRenderer24RenderEverythingBarRoadsEv:near
extern _ZN9CRenderer32RenderFadingInUnderwaterEntitiesEv:near
extern fZero:byte
extern g_breakMan:byte
extern sub_7113b0:near
extern unk_858c84:byte
extern unk_8cd4ec:byte
extern unk_8cd4f0:byte
extern unk_b6f081:byte
extern unk_b6f334:byte
extern unk_c7c724:byte
public _Z11RenderSceneb
public loc_53df5b
public loc_53df5d
public loc_53dfa5
public loc_53e019
public loc_53e071
public loc_53e073
public loc_53e0f7
public loc_53e130
public loc_53e156
.text segment byte public use32 'CODE'
_Z11RenderSceneb:
fld dword ptr ds:[_ZN8CWeather14UnderWaternessE]
sub esp, 8
fcomp dword ptr ds:[fZero]
push ebx
fnstsw ax
test ah, 041h
jne short loc_53df5b
mov bl, 1
jmp short loc_53df5d
loc_53df5b:
xor bl, bl
loc_53df5d:
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 1
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 0
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 0
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 0
push 0Ch
call dword ptr [eax + 020h]
mov eax, dword ptr ds:[unk_c7c724]
add esp, 020h
test eax, eax
jne short loc_53dfa5
call near ptr _ZN13CMovingThings19Render_BeforeCloudsEv
call near ptr _ZN7CClouds6RenderEv
loc_53dfa5:
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 6
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 8
call dword ptr [edx + 020h]
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 7
call dword ptr [eax + 020h]
add esp, 018h
call near ptr _Z17DoRWRenderHorizonv
call near ptr _ZN9CRenderer11RenderRoadsEv
call near ptr _ZN8CCoronas17RenderReflectionsEv
call near ptr _ZN9CRenderer24RenderEverythingBarRoadsEv
push 0
mov ecx, offset g_breakMan
call near ptr _ZN14BreakManager_c6RenderEh
call near ptr _ZN9CRenderer32RenderFadingInUnderwaterEntitiesEv
test bl, bl
jne short loc_53e019
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [ecx + 020h]
call near ptr _ZN11CWaterLevel11RenderWaterEv
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [edx + 020h]
add esp, 010h
loc_53e019:
call near ptr _ZN9CRenderer22RenderFadingInEntitiesEv
mov al, byte ptr ds:[_ZN8CMirrors20bRenderingReflectionE]
test al, al
jne near ptr loc_53e0f7
movzx eax, byte ptr ds:[unk_b6f081]
fld dword ptr ds:[unk_8cd4f0]
fmul dword ptr ds:[unk_8cd4ec]
mov ecx, dword ptr ds:[Camera]
imul eax, eax, 0238h
fld dword ptr [ecx + 080h]
fstp dword ptr [esp + 4]
fld dword ptr [eax + unk_b6f334]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_53e071
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_53e073
loc_53e071:
fchs
loc_53e073:
fld st(1)
push ecx
fmul dword ptr ds:[unk_858c84]
fsub st(0), st(2)
fmul st(0), st(1)
fadd st(0), st(2)
fld dword ptr [ecx + 084h]
fsub dword ptr [esp + 8]
fmulp st(1), st(0)
fstp dword ptr [esp + 0Ch]
fstp st(0)
fstp st(0)
call near ptr _Z17RwCameraEndUpdateP8RwCamera
fld dword ptr [esp + 0Ch]
mov ecx, dword ptr ds:[Camera]
fadd dword ptr [esp + 8]
fstp dword ptr [esp]
push ecx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
mov edx, dword ptr ds:[Camera]
push edx
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
call near ptr _ZN8CShadows19UpdateStaticShadowsEv
call near ptr _ZN8CShadows19RenderStaticShadowsEb
call near ptr _ZN8CShadows19RenderStoredShadowsEb
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr ds:[Camera]
push ecx
push edx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
mov eax, dword ptr ds:[Camera]
push eax
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 01Ch
loc_53e0f7:
push 1
mov ecx, offset g_breakMan
call near ptr _ZN14BreakManager_c6RenderEh
call near ptr _ZN9CPlantMgr6RenderEv
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [ecx + 020h]
mov eax, dword ptr ds:[unk_c7c724]
add esp, 8
test eax, eax
jne short loc_53e130
call near ptr _ZN7CClouds22RenderBottomFromHeightEv
call near ptr _ZN8CWeather17RenderRainStreaksEv
call near ptr _ZN8CCoronas19RenderSunReflectionEv
loc_53e130:
test bl, bl
pop ebx
je short loc_53e156
mov edx, dword ptr ds:[_RwEngineInstance]
push 1
push 014h
call dword ptr [edx + 020h]
call near ptr _ZN11CWaterLevel11RenderWaterEv
mov eax, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [eax + 020h]
add esp, 010h
loc_53e156:
add esp, 8
jmp near ptr sub_7113b0
db 090h,090h
.text ends
end
