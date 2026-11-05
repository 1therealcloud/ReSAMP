.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E60__constructor:near
extern _Z13FindPlayerPedi:near
extern _vmt_CTaskAllocator_870E78:byte
public _CTaskAllocator_870E78__constructor
.text segment byte public use32 'CODE'
_CTaskAllocator_870E78__constructor:
push esi
push -1
mov esi, ecx
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esp + 0Ch]
add esp, 4
push eax
mov eax, dword ptr [esp + 010h]
push eax
push ecx
mov ecx, esi
call near ptr _CTaskAllocator_870E60__constructor
mov edx, dword ptr [esp + 010h]
mov dword ptr [esi], offset _vmt_CTaskAllocator_870E78
mov dword ptr [esi + 01Ch], edx
mov eax, esi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
