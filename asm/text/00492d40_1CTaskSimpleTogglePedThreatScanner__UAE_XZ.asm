.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleTogglePedThreatScanner@@6B@:byte
extern _ZN11CTaskSimpleD2Ev:near
public ??1CTaskSimpleTogglePedThreatScanner@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskSimpleTogglePedThreatScanner@@UAE@XZ:
mov dword ptr [ecx], offset ??_7CTaskSimpleTogglePedThreatScanner@@6B@
jmp near ptr _ZN11CTaskSimpleD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
