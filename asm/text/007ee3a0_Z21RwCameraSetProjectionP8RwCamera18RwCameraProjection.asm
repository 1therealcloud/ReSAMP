.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CameraUpdateZShiftScale:near
extern _Z10RwErrorSetP7RwError:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _Z8_rwerroriz:near
extern aInvalidProject:byte
public _Z21RwCameraSetProjectionP8RwCamera18RwCameraProjection
public loc_7ee3c8
public loc_7ee3d8
.text segment byte public use32 'CODE'
_Z21RwCameraSetProjectionP8RwCamera18RwCameraProjection:
mov eax, dword ptr [esp + 8]
sub esp, 8
test eax, eax
jle short loc_7ee3d8
cmp eax, 2
jg short loc_7ee3d8
push esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_7ee3c8
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_7ee3c8:
push esi
call near ptr _CameraUpdateZShiftScale
add esp, 4
mov eax, esi
pop esi
add esp, 8
ret
loc_7ee3d8:
push offset aInvalidProject
push 080000003h
mov dword ptr [esp + 8], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 0Ch], eax
lea eax, [esp + 8]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 0Ch
xor eax, eax
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
