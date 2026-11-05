.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexJump@@QAE@I@Z:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb:near
extern _ZN5CTasknwEj:near
extern __vt__CTaskSimpleHitWall:byte
extern _eh_handler_655390:near
extern aHitwall:byte
public sub_655390
public loc_6553c4
public loc_6553c6
public loc_6553d8
public loc_65542a
.text segment byte public use32 'CODE'
sub_655390:
mov eax, dword ptr fs:[0]
mov ecx, dword ptr [esp + 4]
push -1
push offset _eh_handler_655390
push eax
xor eax, eax
cmp ecx, 0D3h
mov dword ptr fs:[0], esp
push esi
je short loc_65542a
cmp ecx, 019Bh
je short loc_6553d8
cmp ecx, 0516h
jne short loc_6553c6
loc_6553c4:
xor eax, eax
loc_6553c6:
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_6553d8:
push 020h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 014h], esi
test esi, esi
mov dword ptr [esp + 0Ch], 1
je short loc_6553c4
push 0
push offset aHitwall
push 019Bh
push 040800000h
push 026h
push 0
mov ecx, esi
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfiPKcb
mov dword ptr [esi], offset __vt__CTaskSimpleHitWall
mov eax, esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
loc_65542a:
push 014h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_6553c4
push 0
mov ecx, eax
call near ptr ??0CTaskComplexJump@@QAE@I@Z
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h
.text ends
end
