.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _pl253F2F3_Offset:byte
public _Z13SetPipelineIDP8RpAtomicj
.text segment byte public use32 'CODE'
_Z13SetPipelineIDP8RpAtomicj:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[_pl253F2F3_Offset]
mov dword ptr [edx + ecx*1], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
