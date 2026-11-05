.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN26CTaskComplexUseWaterCannon17CreateNextSubTaskEP4CPed
.text segment byte public use32 'CODE'
_ZN26CTaskComplexUseWaterCannon17CreateNextSubTaskEP4CPed:
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
xor eax, eax
ret 4
db 090h,090h,090h
.text ends
end
