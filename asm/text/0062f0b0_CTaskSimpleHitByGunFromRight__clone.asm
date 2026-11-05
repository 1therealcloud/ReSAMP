.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleHitByGunFromRight:byte
extern _eh_handler_62f0b0:near
extern aHitbygunfromrig:byte
public CTaskSimpleHitByGunFromRight__clone
public loc_62f103
.text segment byte public use32 'CODE'
CTaskSimpleHitByGunFromRight__clone:
push -1
push offset _eh_handler_62f0b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 4], esi
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 010h], eax
je short loc_62f103
push eax
push offset aHitbygunfromrig
push 019Ah
push 040800000h
push 01Fh
push eax
mov ecx, esi
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov dword ptr [esi], offset __vt__CTaskSimpleHitByGunFromRight
mov eax, esi
loc_62f103:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
