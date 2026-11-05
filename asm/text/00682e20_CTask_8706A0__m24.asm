.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleChatC2Ei:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _eh_handler_682e20:near
extern g_InterestingEvents:byte
extern random:near
public CTask_8706A0__m24
public loc_682e72
public loc_682e98
public loc_682ed5
public loc_682f2b
public loc_682f76
public loc_682fc1
public loc_682ffa
public loc_68303c
.text segment byte public use32 'CODE'
CTask_8706A0__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_682e20
push eax
mov dword ptr fs:[0], esp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
test eax, eax
push edi
je near ptr loc_68303c
mov al, byte ptr [esi + 0Ch]
test al, al
je near ptr loc_682ffa
mov ax, word ptr [esi + 018h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
mov edi, dword ptr [esp + 018h]
jle short loc_682e72
push 0
push 0
push 0
push 03F800000h
push 0
push eax
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_682e72:
push edi
push 1
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
movsx eax, word ptr [esi + 018h]
cmp eax, 0A4h
je short loc_682ed5
cmp eax, 0A6h
jle short loc_682e98
cmp eax, 0A8h
jle short loc_682ed5
loc_682e98:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 3
je near ptr loc_68303c
push 0F423Fh
mov ecx, eax
call near ptr _ZN15CTaskSimpleChatC2Ei
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_682ed5:
push 3
push 0
call near ptr random
add esp, 8
test eax, eax
jne short loc_682f2b
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je near ptr loc_68303c
push 0
push 040800000h
push 0A6h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_682f2b:
cmp eax, 1
jne short loc_682f76
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je near ptr loc_68303c
push 0
push 040800000h
push 0A7h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_682f76:
cmp eax, 2
jne short loc_682fc1
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 2
je near ptr loc_68303c
push 0
push 040800000h
push 0A8h
push 0
mov ecx, eax
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_682fc1:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 5
je short loc_68303c
push 0FA0h
mov ecx, eax
call near ptr _ZN15CTaskSimpleChatC2Ei
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_682ffa:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 4
je short loc_68303c
push 041000000h
push 0
push 0
push 0F423Fh
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_68303c:
mov ecx, dword ptr [esp + 8]
pop edi
xor eax, eax
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
