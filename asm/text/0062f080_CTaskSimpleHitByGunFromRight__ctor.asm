.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern __vt__CTaskSimpleHitByGunFromRight:byte
extern aHitbygunfromrig:byte
public CTaskSimpleHitByGunFromRight__ctor
.text segment byte public use32 'CODE'
CTaskSimpleHitByGunFromRight__ctor:
push esi
push 0
push offset aHitbygunfromrig
push 019Ah
push 040800000h
push 01Fh
push 0
mov esi, ecx
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov dword ptr [esi], offset __vt__CTaskSimpleHitByGunFromRight
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
