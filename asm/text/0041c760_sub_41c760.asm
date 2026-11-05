.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _eh_handler_41c760:near
extern _rand:near
public sub_41c760
public loc_41c7a8
public loc_41c7d0
public loc_41c7d2
public loc_41c7f2
public loc_41c807
public loc_41c829
public loc_41c855
public loc_41c857
public loc_41c879
public loc_41c88c
.text segment byte public use32 'CODE'
sub_41c760:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_41c760
push eax
mov dword ptr fs:[0], esp
push ebp
push esi
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 0460h]
xor ebp, ebp
cmp eax, ebp
push edi
je near ptr loc_41c7f2
mov eax, dword ptr [eax + 047Ch]
push 0452h
mov ecx, eax
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
cmp eax, ebp
je short loc_41c7a8
or byte ptr [eax + 030h], 2
jmp short loc_41c7f2
loc_41c7a8:
db 068h,034h,00h,00h,00h ; push 0x34
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
cmp eax, ebp
mov dword ptr [esp + 014h], ebp
je short loc_41c7d0
push ebp
push 1
push ebp
push ebp
push esi
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_41c7d2
loc_41c7d0:
xor eax, eax
loc_41c7d2:
mov ecx, dword ptr [esi + 0460h]
mov ecx, dword ptr [ecx + 047Ch]
push ebp
push 3
push eax
add ecx, 4
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_41c7f2:
mov al, byte ptr [esi + 0488h]
test al, al
jbe near ptr loc_41c88c
lea edi, [esi + 0464h]
nop
loc_41c807:
mov eax, dword ptr [edi]
test eax, eax
je short loc_41c879
mov eax, dword ptr [eax + 047Ch]
push 0452h
mov ecx, eax
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_41c829
or byte ptr [eax + 030h], 2
jmp short loc_41c879
loc_41c829:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 1
je short loc_41c855
push 0
push 1
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_41c857
loc_41c855:
xor eax, eax
loc_41c857:
mov edx, dword ptr [edi]
mov ecx, dword ptr [edx + 047Ch]
push 0
push 3
push eax
add ecx, 4
mov dword ptr [esp + 020h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
call near ptr _rand
loc_41c879:
movzx eax, byte ptr [esi + 0488h]
inc ebp
add edi, 4
cmp ebp, eax
jl near ptr loc_41c807
loc_41c88c:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebp
add esp, 0Ch
ret
db 090h,090h
.text ends
end
