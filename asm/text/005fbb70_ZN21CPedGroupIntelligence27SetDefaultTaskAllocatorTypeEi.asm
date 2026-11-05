.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CPedGroupIntelligence23SetDefaultTaskAllocatorEPK29CPedGroupDefaultTaskAllocator:near
extern _ZN30CPedGroupDefaultTaskAllocators3GetEi:near
public _ZN21CPedGroupIntelligence27SetDefaultTaskAllocatorTypeEi
.text segment byte public use32 'CODE'
_ZN21CPedGroupIntelligence27SetDefaultTaskAllocatorTypeEi:
mov eax, dword ptr [esp + 4]
push eax
mov edx, ecx
call near ptr _ZN30CPedGroupDefaultTaskAllocators3GetEi
add esp, 4
mov dword ptr [esp + 4], eax
mov ecx, edx
jmp near ptr _ZN21CPedGroupIntelligence23SetDefaultTaskAllocatorEPK29CPedGroupDefaultTaskAllocator
db 090h,090h,090h,090h,090h,090h
.text ends
end
