.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTaskComplexJump@@UAE@XZ:near
extern ??_7CTaskComplexClimb@@6B@:byte
public ??1CTaskComplexClimb@@UAE@XZ
.text segment byte public use32 'CODE'
??1CTaskComplexClimb@@UAE@XZ:
mov dword ptr [ecx], offset ??_7CTaskComplexClimb@@6B@
jmp near ptr ??1CTaskComplexJump@@UAE@XZ
db 090h,090h,090h,090h,090h
.text ends
end
