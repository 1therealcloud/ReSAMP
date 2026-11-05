.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
public _RwCameraSetViewOffset
public loc_7ee1c4
.text segment byte public use32 'CODE'
_RwCameraSetViewOffset:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
mov dword ptr [esi + 078h], ecx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [esi + 4]
mov dword ptr [esi + 07Ch], edx
test eax, eax
je short loc_7ee1c4
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_7ee1c4:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
