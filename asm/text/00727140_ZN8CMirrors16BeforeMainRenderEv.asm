.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern TheCamera:byte
extern _Z11RenderSceneb:near
extern _Z12DefinedStatev:near
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RsCameraBeginUpdateP8RwCamera:near
extern _ZN18CVisibilityPlugins18ms_weaponPedsForPCE:byte
extern _ZN18CVisibilityPlugins21RenderWeaponPedsForPCEv:near
extern _ZN8CMirrors20bRenderingReflectionE:byte
extern _ZN8CMirrors7pBufferE:byte
extern _ZN8CMirrors8pZBufferE:byte
extern sub_51a560:near
extern sub_51a5a0:near
extern sub_53e8d0:near
extern sub_70f9b0:near
extern unk_c7c724:byte
public _ZN8CMirrors16BeforeMainRenderEv
public loc_7271a9
public loc_7271b7
public loc_727222
public loc_727224
.text segment byte public use32 'CODE'
_ZN8CMirrors16BeforeMainRenderEv:
push ecx
mov eax, dword ptr ds:[unk_c7c724]
push ebx
xor ebx, ebx
cmp eax, ebx
je near ptr loc_727224
mov eax, dword ptr ds:[Camera]
mov ecx, dword ptr ds:[_ZN8CMirrors7pBufferE]
push esi
mov esi, dword ptr [eax + 060h]
push edi
mov edi, dword ptr [eax + 064h]
mov dword ptr [eax + 060h], ecx
mov edx, dword ptr ds:[Camera]
mov eax, dword ptr ds:[_ZN8CMirrors8pZBufferE]
mov ecx, offset TheCamera
mov dword ptr [edx + 064h], eax
call near ptr sub_51a560
mov byte ptr [esp + 0Ch], bl
mov byte ptr [esp + 0Dh], bl
mov byte ptr [esp + 0Eh], bl
mov byte ptr [esp + 0Fh], 0FFh
call near ptr sub_70f9b0
test al, al
je short loc_7271a9
mov edx, dword ptr ds:[Camera]
push 7
lea ecx, [esp + 010h]
push ecx
push edx
jmp short loc_7271b7
loc_7271a9:
mov ecx, dword ptr ds:[Camera]
push 3
lea eax, [esp + 010h]
push eax
push ecx
loc_7271b7:
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
mov edx, dword ptr ds:[Camera]
add esp, 0Ch
push edx
call near ptr _Z19RsCameraBeginUpdateP8RwCamera
add esp, 4
test eax, eax
je short loc_727222
mov byte ptr ds:[_ZN8CMirrors20bRenderingReflectionE], 1
call near ptr _Z12DefinedStatev
call near ptr _Z11RenderSceneb
call near ptr _ZN18CVisibilityPlugins21RenderWeaponPedsForPCEv
mov ecx, offset _ZN18CVisibilityPlugins18ms_weaponPedsForPCE
call near ptr sub_53e8d0
mov eax, dword ptr ds:[Camera]
push eax
mov byte ptr ds:[_ZN8CMirrors20bRenderingReflectionE], bl
call near ptr _Z17RwCameraEndUpdateP8RwCamera
mov ecx, dword ptr ds:[Camera]
mov dword ptr [ecx + 060h], esi
mov edx, dword ptr ds:[Camera]
add esp, 4
mov ecx, offset TheCamera
mov dword ptr [edx + 064h], edi
call near ptr sub_51a5a0
loc_727222:
pop edi
pop esi
loc_727224:
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
