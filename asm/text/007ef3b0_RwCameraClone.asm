.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CameraUpdateZShiftScale:near
extern _Z14RwCameraCreatev:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
extern __rwPluginRegistryCopyObject:near
extern _cameraTKList:byte
public _RwCameraClone
public loc_7ef3be
.text segment byte public use32 'CODE'
_RwCameraClone:
push esi
call near ptr _Z14RwCameraCreatev
mov esi, eax
test esi, esi
jne short loc_7ef3be
pop esi
ret
loc_7ef3be:
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 4]
push eax
push esi
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov ecx, dword ptr [edi + 018h]
push esi
mov dword ptr [esi + 018h], ecx
mov edx, dword ptr [edi + 01Ch]
mov dword ptr [esi + 01Ch], edx
mov eax, dword ptr [edi + 068h]
mov dword ptr [esi + 068h], eax
mov ecx, dword ptr [edi + 06Ch]
mov dword ptr [esi + 06Ch], ecx
mov edx, dword ptr [edi + 070h]
mov dword ptr [esi + 070h], edx
mov eax, dword ptr [edi + 074h]
mov dword ptr [esi + 074h], eax
mov ecx, dword ptr [edi + 078h]
mov dword ptr [esi + 078h], ecx
mov edx, dword ptr [edi + 07Ch]
mov dword ptr [esi + 07Ch], edx
mov eax, dword ptr [edi + 080h]
mov dword ptr [esi + 080h], eax
mov ecx, dword ptr [edi + 084h]
mov dword ptr [esi + 084h], ecx
mov edx, dword ptr [edi + 088h]
mov dword ptr [esi + 088h], edx
mov eax, dword ptr [edi + 060h]
mov dword ptr [esi + 060h], eax
mov ecx, dword ptr [edi + 064h]
mov dword ptr [esi + 064h], ecx
mov edx, dword ptr [edi + 014h]
mov dword ptr [esi + 014h], edx
call near ptr _CameraUpdateZShiftScale
push edi
push esi
push offset _cameraTKList
call near ptr __rwPluginRegistryCopyObject
add esp, 018h
mov eax, esi
pop edi
pop esi
ret
db 090h,090h,090h
.text ends
end
