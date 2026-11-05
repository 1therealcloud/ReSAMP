.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern __vt__CTaskSimpleHitByGunFromLeft:byte
extern aHitbygunfromlef:byte
public CTask_86DC88__constructor
.text segment byte public use32 'CODE'
CTask_86DC88__constructor:
push esi
push 0
push offset aHitbygunfromlef
push 0199h
push 040800000h
push 01Dh
push 0
mov esi, ecx
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov dword ptr [esi], offset __vt__CTaskSimpleHitByGunFromLeft
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
