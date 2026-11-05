.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskComplexPartnerD2Ev:near
extern __vt__CTask_870754:byte
public CTask_870754__destructor
.text segment byte public use32 'CODE'
CTask_870754__destructor:
mov dword ptr [ecx], offset __vt__CTask_870754
jmp near ptr _ZN19CTaskComplexPartnerD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
