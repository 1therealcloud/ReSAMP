.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZTV25CEventAcquaintancePedHate:byte
public ??1CEventAcquaintancePedHate@@UAE@XZ
.text segment byte public use32 'CODE'
??1CEventAcquaintancePedHate@@UAE@XZ:
mov dword ptr [ecx], offset _ZTV25CEventAcquaintancePedHate
jmp near ptr _ZN21CEventAcquaintancePedD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
