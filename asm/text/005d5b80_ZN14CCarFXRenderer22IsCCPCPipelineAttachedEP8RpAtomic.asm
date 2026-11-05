.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13GetPipelineIDP8RpAtomic:near
public _ZN14CCarFXRenderer22IsCCPCPipelineAttachedEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN14CCarFXRenderer22IsCCPCPipelineAttachedEP8RpAtomic:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _Z13GetPipelineIDP8RpAtomic
sub eax, 053F2009Ah
add esp, 4
neg eax
sbb eax, eax
inc eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
