.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN20CTaskComplexSequenceD2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_69c4d0:near
extern dummy_699DB0:near
extern sub_5f7540:near
extern sub_699dd0:near
extern sub_699f50:near
extern sub_69a3b0:near
extern sub_69a420:near
extern sub_69a450:near
extern sub_69b700:near
extern sub_69c3f0:near
extern unk_c1a458:byte
public sub_69c4d0
public loc_69c55f
public loc_69c5a0
public loc_69c5f6
public loc_69c5f8
public loc_69c609
public loc_69c643
public loc_69c645
public loc_69c686
public loc_69c688
public loc_69c6d0
public loc_69c6e4
.text segment byte public use32 'CODE'
sub_69c4d0:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_69c4d0
push eax
mov dword ptr fs:[0], esp
sub esp, 0C4h
push ebx
push ebp
push esi
mov esi, ecx
push edi
lea ecx, [esp + 058h]
call near ptr dummy_699DB0
mov eax, dword ptr [esi + 01Ch]
xor ebx, ebx
cmp eax, ebx
jl near ptr loc_69c6d0
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ebp, dword ptr [esp + 0E4h]
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], 0BB8h
mov byte ptr [esi + 018h], 1
mov eax, dword ptr [ebp]
add eax, 8
push eax
lea ecx, [esp + 05Ch]
call near ptr sub_699dd0
mov eax, dword ptr [ebp]
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je short loc_69c55f
mov eax, dword ptr [ebp]
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_69c55f
lea ecx, [esp + 058h]
call near ptr sub_69a420
loc_69c55f:
mov ecx, dword ptr [esi + 01Ch]
push ecx
lea ecx, [esp + 05Ch]
call near ptr sub_69a450
mov edx, dword ptr [esi + 01Ch]
push edx
mov ecx, offset unk_c1a458
call near ptr sub_69a3b0
lea eax, [esp + 058h]
push eax
call near ptr sub_69b700
mov eax, dword ptr [esp + 05Ch]
add esp, 4
xor edi, edi
cmp eax, ebx
jle near ptr loc_69c6e4
jmp short loc_69c5a0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_69c5a0:
mov esi, dword ptr [esp + edi*4 + 05Ch]
lea ecx, [esp + 018h]
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov eax, dword ptr [esi + 046Ch]
test ah, 1
mov dword ptr [esp + 0DCh], ebx
je short loc_69c609
cmp dword ptr [esi + 058Ch], ebx
je short loc_69c609
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov byte ptr [esp + 0DCh], 1
je short loc_69c5f6
mov ecx, dword ptr [esi + 058Ch]
push ebx
push 1
push ebx
push ebx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_69c5f8
loc_69c5f6:
xor eax, eax
loc_69c5f8:
push eax
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 0E0h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
loc_69c609:
lea edx, [esp + 014h]
push edx
push esi
call near ptr sub_699f50
push 038h
call near ptr _ZN5CTasknwEj
add esp, 0Ch
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov byte ptr [esp + 0DCh], 2
je short loc_69c643
mov ecx, dword ptr [esp + 014h]
push 2
push ebx
push ebx
push ebx
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_69c645
loc_69c643:
xor eax, eax
loc_69c645:
push eax
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 0E0h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
cmp eax, ebx
mov byte ptr [esp + 0DCh], 3
je short loc_69c686
push 041000000h
push ebx
push 1
push 0F423Fh
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_69c688
loc_69c686:
xor eax, eax
loc_69c688:
push eax
lea ecx, [esp + 01Ch]
mov byte ptr [esp + 0E0h], bl
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push ebx
push -1
lea eax, [ebp + 0Ch]
push eax
lea edx, [esp + 024h]
push edx
push esi
mov ecx, ebp
call near ptr sub_5f7540
lea ecx, [esp + 018h]
mov dword ptr [esp + 0DCh], 0FFFFFFFFh
call near ptr _ZN20CTaskComplexSequenceD2Ev
mov eax, dword ptr [esp + 058h]
inc edi
cmp edi, eax
jl near ptr loc_69c5a0
jmp short loc_69c6e4
loc_69c6d0:
cmp dword ptr [esi + 4], ebx
je short loc_69c6e4
mov eax, dword ptr [esp + 0E4h]
push eax
mov ecx, esi
call near ptr sub_69c3f0
loc_69c6e4:
mov ecx, dword ptr [esp + 0D4h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0D0h
ret 4
db 090h
.text ends
end
