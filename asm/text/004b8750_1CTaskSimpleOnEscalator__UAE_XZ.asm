.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0_7CTaskSimpleOnEscalator@@6B@:byte
extern ??1CTaskSimpleStandStill@@UAE@XZ:near
public ??1CTaskSimpleOnEscalator@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskSimpleOnEscalator@@UAE@XZ:
mov dword ptr [ecx], offset ??0_7CTaskSimpleOnEscalator@@6B@
jmp near ptr ??1CTaskSimpleStandStill@@UAE@XZ
db 090h,090h,090h,090h,090h
.text ends
end
