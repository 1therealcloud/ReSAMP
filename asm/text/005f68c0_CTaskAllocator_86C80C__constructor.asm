.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E90__constructor:near
extern _vmt_CTaskAllocator_86C80C:byte
public _CTaskAllocator_86C80C__constructor
.text segment byte public use32 'CODE'
_CTaskAllocator_86C80C__constructor:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _CTaskAllocator_870E90__constructor
mov dword ptr [esi], offset _vmt_CTaskAllocator_86C80C
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
