.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskComplexPartnerD2Ev:near
extern __vt__CTask_87078C:byte
public _CTask_87078C__destructor
.text segment byte public use32 'CODE'
_CTask_87078C__destructor:
mov dword ptr [ecx], offset __vt__CTask_87078C
jmp near ptr _ZN19CTaskComplexPartnerD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
