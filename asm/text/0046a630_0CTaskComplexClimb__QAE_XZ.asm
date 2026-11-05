.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexJump@@QAE@I@Z:near
extern ??_7CTaskComplexClimb@@6B@:byte
public ??0CTaskComplexClimb@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTaskComplexClimb@@QAE@XZ:
push esi
push 1
mov esi, ecx
call near ptr ??0CTaskComplexJump@@QAE@I@Z
mov dword ptr [esi], offset ??_7CTaskComplexClimb@@6B@
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
