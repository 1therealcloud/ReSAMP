.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleStandStill@@6B@:byte
extern _ZN11CTaskSimpleD2Ev:near
public ??1CTaskSimpleStandStill@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskSimpleStandStill@@UAE@XZ:
mov dword ptr [ecx], offset ??_7CTaskSimpleStandStill@@6B@
jmp near ptr _ZN11CTaskSimpleD2Ev
db 090h,090h,090h,090h,090h
.text ends
end
