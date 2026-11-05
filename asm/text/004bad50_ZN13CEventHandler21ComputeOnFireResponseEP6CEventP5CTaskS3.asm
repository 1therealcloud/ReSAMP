.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexOnFireC2Ev:near
extern _ZN23CTaskSimplePlayerOnFireC2Ev:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_4bad50:near
public _ZN13CEventHandler21ComputeOnFireResponseEP6CEventP5CTaskS3_
public loc_4badc0
public loc_4badd7
public loc_4badfa
public loc_4badfc
public loc_4badff
.text segment byte public use32 'CODE'
_ZN13CEventHandler21ComputeOnFireResponseEP6CEventP5CTaskS3_:
push -1
push offset _eh_handler_4bad50
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4badd7
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + 047Ch]
push 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne short loc_4badff
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4badc0
mov ecx, eax
call near ptr _ZN23CTaskSimplePlayerOnFireC2Ev
mov dword ptr [esi + 030h], eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
loc_4badc0:
xor eax, eax
mov dword ptr [esi + 030h], eax
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
loc_4badd7:
push 0Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_4badfa
mov ecx, eax
call near ptr _ZN18CTaskComplexOnFireC2Ev
jmp short loc_4badfc
loc_4badfa:
xor eax, eax
loc_4badfc:
mov dword ptr [esi + 024h], eax
loc_4badff:
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
