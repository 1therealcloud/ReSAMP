.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN5CTasknwEj:near
extern _ZN7CWanted20SetWantedLevelNoDropEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_4bb740:near
public sub_4bb740
public loc_4bb7ad
public loc_4bb7af
public loc_4bb7d3
public loc_4bb7d5
public loc_4bb7de
.text segment byte public use32 'CODE'
sub_4bb740:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4bb740
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push ebx
push esi
mov esi, dword ptr [eax + 010h]
push edi
mov edi, dword ptr [eax + 0Ch]
test edi, edi
mov ebx, ecx
je short loc_4bb7de
test esi, esi
je short loc_4bb7de
mov eax, dword ptr [ebx]
cmp dword ptr [eax + 058Ch], esi
jne short loc_4bb7de
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_4bb7de
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
test eax, eax
mov dword ptr [esp + 014h], 0
je short loc_4bb7ad
push 0
push 1
push 0
push 0
push esi
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_4bb7af
loc_4bb7ad:
xor eax, eax
loc_4bb7af:
mov ecx, edi
mov dword ptr [esp + 014h], 0FFFFFFFFh
mov dword ptr [ebx + 024h], eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4bb7de
mov eax, dword ptr [edi + 0480h]
test eax, eax
je short loc_4bb7d3
mov eax, dword ptr [eax]
jmp short loc_4bb7d5
loc_4bb7d3:
xor eax, eax
loc_4bb7d5:
push 1
mov ecx, eax
call near ptr _ZN7CWanted20SetWantedLevelNoDropEi
loc_4bb7de:
mov ecx, dword ptr [esp + 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
