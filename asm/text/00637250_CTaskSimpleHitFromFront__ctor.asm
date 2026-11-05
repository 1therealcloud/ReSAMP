.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern __vt__CTaskSimpleHitFromFront:byte
extern aHitfromfront:byte
public CTaskSimpleHitFromFront__ctor
.text segment byte public use32 'CODE'
CTaskSimpleHitFromFront__ctor:
push esi
push 0
push offset aHitfromfront
push 0194h
push 040800000h
push 020h
push 0
mov esi, ecx
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov dword ptr [esi], offset __vt__CTaskSimpleHitFromFront
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
