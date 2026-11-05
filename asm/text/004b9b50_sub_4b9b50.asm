.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _eh_handler_4b9b50:near
extern unk_86f678:byte
extern unk_c18cf0:byte
public sub_4b9b50
public loc_4b9bc5
public loc_4b9bc7
public loc_4b9bca
.text segment byte public use32 'CODE'
sub_4b9b50:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b9b50
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
push esi
mov esi, dword ptr [eax + 0Ch]
test esi, esi
push edi
mov edi, ecx
je short loc_4b9bca
mov ecx, dword ptr [edi]
push 0
push 0
push 0
push 03F800000h
push 0
push 045h
call near ptr _ZN4CPed3SayEtjfhhh
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_4b9bc5
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
push edx
push -1
push 042C80000h
push 1
push esi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_4b9bc7
loc_4b9bc5:
xor eax, eax
loc_4b9bc7:
mov dword ptr [edi + 024h], eax
loc_4b9bca:
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h
.text ends
end
