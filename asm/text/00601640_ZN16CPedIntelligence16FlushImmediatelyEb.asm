.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup5FlushEb:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN22CPedScriptedTaskRecord7ProcessEv:near
extern _ZN23CTaskSimplePlayerOnFootC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_601640:near
extern sub_4c3820:near
extern sub_5f88d0:near
extern sub_673d00:near
extern sub_6818a0:near
public _ZN16CPedIntelligence16FlushImmediatelyEb
public loc_601687
public loc_6016bb
public loc_6016bd
public loc_601709
public loc_601710
public loc_601714
public loc_601744
public loc_6017ad
public loc_6017b7
public loc_6017e6
public loc_6017fa
public loc_60180d
public loc_60184f
public loc_601890
public loc_60189c
public loc_6018a5
public loc_6018b1
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence16FlushImmediatelyEb:
push -1
push offset _eh_handler_601640
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebp
push esi
mov ebp, ecx
mov esi, dword ptr [ebp + 010h]
push edi
xor edi, edi
cmp esi, edi
mov dword ptr [esp + 018h], ebp
mov dword ptr [esp + 0Ch], edi
je short loc_601687
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0F3h
jne short loc_601687
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
mov dword ptr [esp + 0Ch], eax
loc_601687:
add ebp, 4
push 4
mov ecx, ebp
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_6016bb
push 4
mov ecx, ebp
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0133h
jne short loc_6016bb
push 4
mov ecx, ebp
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov esi, eax
jmp short loc_6016bd
loc_6016bb:
xor esi, esi
loc_6016bd:
cmp esi, edi
push ebx
mov dword ptr [esp + 014h], 0FFFFFFFFh
je short loc_601710
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0133h
jne short loc_601710
mov eax, dword ptr [esi + 8]
cmp eax, edi
je short loc_601710
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 4
mov ecx, esi
jne short loc_601709
movzx edx, byte ptr [eax + 013Ch]
mov ebx, dword ptr [eax + 01Ch]
mov eax, dword ptr [esi]
shr ebx, 7
mov dword ptr [esp + 014h], edx
and bl, 1
call dword ptr [eax + 4]
mov edi, eax
jmp short loc_601714
loc_601709:
mov edx, dword ptr [esi]
call dword ptr [edx + 4]
mov edi, eax
loc_601710:
mov bl, byte ptr [esp + 030h]
loc_601714:
push 3
mov ecx, ebp
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov esi, eax
test esi, esi
mov dword ptr [esp + 018h], 0
je short loc_601744
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 0131h
jne short loc_601744
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
mov dword ptr [esp + 018h], eax
loc_601744:
mov esi, dword ptr [esp + 01Ch]
push 1
lea ecx, [esi + 068h]
call near ptr _ZN11CEventGroup5FlushEb
lea ecx, [esi + 034h]
call near ptr sub_4c3820
mov ecx, ebp
call near ptr sub_6818a0
call near ptr _ZN22CPedScriptedTaskRecord7ProcessEv
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_6017b7
mov eax, dword ptr [esi]
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
mov dword ptr [esp + 01Ch], eax
je short loc_6017ad
mov ecx, dword ptr [esi]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_6017ad
mov ecx, dword ptr [esi]
push ecx
mov ecx, dword ptr [esp + 020h]
add ecx, 030h
call near ptr sub_5f88d0
mov edx, dword ptr [esp + 010h]
push 0
push 3
push edx
mov ecx, ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
jmp short loc_6017b7
loc_6017ad:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_6017b7:
test edi, edi
je short loc_6017fa
mov ecx, dword ptr [esp + 014h]
cmp ecx, -1
je short loc_6017e6
mov eax, dword ptr [edi + 8]
mov byte ptr [eax + 013Ch], cl
mov eax, dword ptr [edi + 8]
mov edx, dword ptr [eax + 01Ch]
movzx ecx, bl
shl ecx, 7
xor ecx, edx
and ecx, 080h
xor edx, ecx
mov dword ptr [eax + 01Ch], edx
loc_6017e6:
push 4
push edi
mov ecx, ebp
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
mov eax, dword ptr [esi]
mov edx, dword ptr [edi]
push eax
mov ecx, edi
call dword ptr [edx + 01Ch]
loc_6017fa:
mov eax, dword ptr [esp + 018h]
test eax, eax
pop ebx
je short loc_60180d
push 3
push eax
mov ecx, ebp
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_60180d:
mov al, byte ptr [esp + 02Ch]
test al, al
je near ptr loc_6018b1
mov ecx, dword ptr [esi]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_60184f
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 0
je short loc_601890
mov ecx, eax
call near ptr _ZN23CTaskSimplePlayerOnFootC2Ev
mov dword ptr [esp + 024h], 0FFFFFFFFh
jmp short loc_6018a5
loc_60184f:
mov esi, dword ptr [esi]
cmp byte ptr [esi + 0484h], 2
jne short loc_60189c
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 1
je short loc_601890
push 041000000h
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
mov dword ptr [esp + 024h], 0FFFFFFFFh
jmp short loc_6018a5
loc_601890:
xor eax, eax
mov dword ptr [esp + 024h], 0FFFFFFFFh
jmp short loc_6018a5
loc_60189c:
push esi
call near ptr sub_673d00
add esp, 4
loc_6018a5:
push 0
push 4
mov ecx, ebp
push eax
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_6018b1:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
