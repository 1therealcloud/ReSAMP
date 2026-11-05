.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFollowLeaderInFormation__ctor:near
extern CTask_8700D4__constructor:near
extern _ZN5CTasknwEj:near
extern __ftol2:near
extern _eh_handler_5f6c70:near
extern _rand:near
extern unk_858b14:byte
extern unk_859000:byte
extern unk_86fcb0:byte
extern unk_c196e8:byte
extern unk_c196ec:byte
public _ZNK42CPedGroupDefaultTaskAllocatorFollowLimited20AllocateDefaultTasksEP9CPedGroupP4CPed
public loc_5f6ca0
public loc_5f6cae
public loc_5f6cfc
public loc_5f6cfe
public loc_5f6d09
public loc_5f6d26
public loc_5f6d7f
public loc_5f6d81
public loc_5f6d87
.text segment byte public use32 'CODE'
_ZNK42CPedGroupDefaultTaskAllocatorFollowLimited20AllocateDefaultTasksEP9CPedGroupP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5f6c70
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 020h]
push ebp
mov ebp, dword ptr [esp + 028h]
push esi
push edi
lea edi, [ebx + 021Ch]
xor esi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f6ca0:
mov eax, dword ptr [edi]
test eax, eax
je short loc_5f6d09
test ebp, ebp
je short loc_5f6cae
cmp eax, ebp
jne short loc_5f6d09
loc_5f6cae:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 0
je short loc_5f6cfc
mov ecx, dword ptr [esi + unk_c196e8]
fld dword ptr [esi + unk_c196ec]
mov edx, dword ptr [ebx + 028h]
fstp dword ptr [esp + 014h]
mov dword ptr [esp + 010h], ecx
push 041200000h
lea ecx, [esp + 014h]
push ecx
push edx
push ebx
mov ecx, eax
mov dword ptr [esp + 028h], 0
call near ptr CTaskComplexFollowLeaderInFormation__ctor
jmp short loc_5f6cfe
loc_5f6cfc:
xor eax, eax
loc_5f6cfe:
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr [edi + 4], eax
loc_5f6d09:
add esi, 8
add edi, 014h
cmp esi, 038h
jl short loc_5f6ca0
mov eax, dword ptr [ebx + 02A8h]
test eax, eax
je short loc_5f6d87
test ebp, ebp
je short loc_5f6d26
cmp eax, ebp
jne short loc_5f6d87
loc_5f6d26:
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 030h], esi
test esi, esi
mov dword ptr [esp + 024h], 1
je short loc_5f6d7f
call near ptr _rand
mov edx, dword ptr ds:[unk_86fcb0]
and eax, 0FFFFh
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
push edx
push 1
fmul dword ptr ds:[unk_858b14]
push 01388h
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov ecx, esi
push eax
push 4
call near ptr CTask_8700D4__constructor
jmp short loc_5f6d81
loc_5f6d7f:
xor eax, eax
loc_5f6d81:
mov dword ptr [ebx + 02ACh], eax
loc_5f6d87:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h,090h
.text ends
end
