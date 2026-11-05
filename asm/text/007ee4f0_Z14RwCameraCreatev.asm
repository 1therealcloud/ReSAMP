.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CameraBeginUpdate:near
extern _CameraEndUpdate:near
extern _CameraSync:near
extern _CameraUpdateZShiftScale:near
extern _RwEngineInstance:byte
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _cameraTKList:byte
extern unk_c97960:byte
public _Z14RwCameraCreatev
public loc_7ee51a
.text segment byte public use32 'CODE'
_Z14RwCameraCreatev:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97960]
push esi
push 030005h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
xor edx, edx
add esp, 8
cmp esi, edx
jne short loc_7ee51a
xor eax, eax
pop esi
ret
loc_7ee51a:
mov eax, 03F800000h
push esi
mov byte ptr [esi], 4
mov byte ptr [esi + 1], dl
mov byte ptr [esi + 2], dl
mov byte ptr [esi + 3], dl
mov dword ptr [esi + 4], edx
mov dword ptr [esi + 010h], offset _CameraSync
mov dword ptr [esi + 018h], offset _CameraBeginUpdate
mov dword ptr [esi + 01Ch], offset _CameraEndUpdate
mov dword ptr [esi + 06Ch], eax
mov dword ptr [esi + 068h], eax
mov dword ptr [esi + 074h], eax
mov dword ptr [esi + 070h], eax
mov dword ptr [esi + 07Ch], edx
mov dword ptr [esi + 078h], edx
mov dword ptr [esi + 080h], 03D4CCCCDh
mov dword ptr [esi + 084h], 041200000h
mov dword ptr [esi + 088h], 040A00000h
mov dword ptr [esi + 060h], edx
mov dword ptr [esi + 064h], edx
mov dword ptr [esi + 014h], 1
call near ptr _CameraUpdateZShiftScale
push esi
push offset _cameraTKList
mov dword ptr [esi + 02Ch], edx
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
