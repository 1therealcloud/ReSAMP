.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13CameraDestroyP8RwCamera:near
extern _Z13RwFrameCreatev:near
extern _Z14RwCameraCreatev:near
extern _Z14RwRasterCreateiiii:near
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
public _Z12CameraCreateiii
public loc_5ba4dd
public loc_5ba502
public loc_5ba507
.text segment byte public use32 'CODE'
_Z12CameraCreateiii:
push ebp
push esi
call near ptr _Z14RwCameraCreatev
mov esi, eax
test esi, esi
je short loc_5ba507
push ebx
push edi
call near ptr _Z13RwFrameCreatev
push eax
push esi
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov edi, dword ptr [esp + 020h]
mov ebx, dword ptr [esp + 01Ch]
push 2
push 0
push edi
push ebx
call near ptr _Z14RwRasterCreateiiii
mov ebp, dword ptr [esp + 034h]
add esp, 018h
test ebp, ebp
mov dword ptr [esi + 060h], eax
je short loc_5ba4dd
push 1
push 0
push edi
push ebx
call near ptr _Z14RwRasterCreateiiii
add esp, 010h
mov dword ptr [esi + 064h], eax
loc_5ba4dd:
mov eax, dword ptr [esi + 4]
test eax, eax
pop edi
pop ebx
je short loc_5ba507
mov eax, dword ptr [esi + 060h]
test eax, eax
je short loc_5ba507
cmp dword ptr [eax], 0
je short loc_5ba507
test ebp, ebp
je short loc_5ba502
mov eax, dword ptr [esi + 064h]
test eax, eax
je short loc_5ba507
cmp dword ptr [eax], 0
je short loc_5ba507
loc_5ba502:
mov eax, esi
pop esi
pop ebp
ret
loc_5ba507:
push esi
call near ptr _Z13CameraDestroyP8RwCamera
add esp, 4
pop esi
xor eax, eax
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
