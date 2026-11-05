.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern __vt__CTaskSimpleCower:byte
extern aCower:byte
public ??0CTaskSimpleCower@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTaskSimpleCower@@QAE@XZ:
push esi
push 0
push offset aCower
push 019Ch
push 040800000h
push 08Fh
push 0
mov esi, ecx
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov dword ptr [esi], offset __vt__CTaskSimpleCower
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
