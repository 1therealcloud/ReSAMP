.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CEventAcquaintancePedD2Ev:near
extern __vt__CEventAcquaintancePedLike:byte
public CEventAcquaintancePedLike__dtor
.text segment byte public use32 'CODE'
CEventAcquaintancePedLike__dtor:
mov dword ptr [ecx], offset __vt__CEventAcquaintancePedLike
jmp near ptr _ZN21CEventAcquaintancePedD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
