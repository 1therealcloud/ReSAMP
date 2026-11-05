.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern fOne:byte
public _Z21RwCameraSetViewWindowP8RwCameraPK5RwV2d
public loc_7ee44c
.text segment byte public use32 'CODE'
_Z21RwCameraSetViewWindowP8RwCameraPK5RwV2d:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
fld dword ptr ds:[fOne]
mov dword ptr [esi + 068h], ecx
mov edx, dword ptr [eax + 4]
fdiv dword ptr [esi + 068h]
mov dword ptr [esi + 06Ch], edx
mov eax, dword ptr [esi + 4]
test eax, eax
fstp dword ptr [esi + 070h]
fld dword ptr ds:[fOne]
fdiv dword ptr [esi + 06Ch]
fstp dword ptr [esi + 074h]
je short loc_7ee44c
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_7ee44c:
mov eax, esi
pop esi
ret
.text ends
end
