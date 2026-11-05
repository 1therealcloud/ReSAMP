.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleScratchHead@@6B@:byte
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern aScratchhead:byte
public ??0CTaskSimpleScratchHead@@QAE@XZ
.text segment byte public use32 'CODE'
??0CTaskSimpleScratchHead@@QAE@XZ:
push esi
push 0
push offset aScratchhead
push 01A5h
push 040800000h
push 087h
push 0
mov esi, ecx
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov dword ptr [esi], offset ??_7CTaskSimpleScratchHead@@6B@
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
