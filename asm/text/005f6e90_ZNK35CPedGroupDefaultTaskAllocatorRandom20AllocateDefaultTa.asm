.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_86F8FC__constructor:near
extern CTask_86F938__constructor:near
extern _ZN5CTasknwEj:near
extern _eh_handler_5f6e90:near
extern dummy_65EE90:near
extern unk_c196e8:byte
extern unk_c196ec:byte
public _ZNK35CPedGroupDefaultTaskAllocatorRandom20AllocateDefaultTasksEP9CPedGroupP4CPed
public loc_5f6ec0
public loc_5f6ed7
public loc_5f6f3a
public loc_5f6f50
public loc_5f6f52
public loc_5f6f57
public loc_5f6f76
public loc_5f6f9a
public loc_5f6f9c
public loc_5f6fa2
.text segment byte public use32 'CODE'
_ZNK35CPedGroupDefaultTaskAllocatorRandom20AllocateDefaultTasksEP9CPedGroupP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5f6e90
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 024h]
push ebp
push esi
push edi
mov edi, dword ptr [esp + 02Ch]
xor esi, esi
lea ebp, [edi + 021Ch]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5f6ec0:
mov eax, dword ptr [ebp]
test eax, eax
je near ptr loc_5f6f57
test ebx, ebx
je short loc_5f6ed7
cmp eax, ebx
jne near ptr loc_5f6f57
loc_5f6ed7:
push 04Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
xor ecx, ecx
cmp eax, ecx
mov dword ptr [esp + 024h], ecx
je short loc_5f6f3a
fld dword ptr [esi*8 + unk_c196ec]
mov edx, dword ptr [edi + 028h]
fld dword ptr [esi*8 + unk_c196e8]
push 041200000h
mov dword ptr [esp + 01Ch], ecx
fstp dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 014h]
sub esp, 0Ch
fstp dword ptr [esp + 024h]
mov ecx, esp
mov dword ptr [ecx], ebx
mov ebx, dword ptr [esp + 024h]
mov dword ptr [ecx + 4], ebx
mov ebx, dword ptr [esp + 028h]
push esi
push edx
mov dword ptr [ecx + 8], ebx
push edi
mov ecx, eax
call near ptr CTask_86F938__constructor
mov ebx, dword ptr [esp + 030h]
mov ecx, eax
loc_5f6f3a:
mov dword ptr [ebp + 4], ecx
mov al, byte ptr [edi + 4]
test al, al
mov dword ptr [esp + 024h], 0FFFFFFFFh
je short loc_5f6f50
push 1
jmp short loc_5f6f52
loc_5f6f50:
push 0
loc_5f6f52:
call near ptr dummy_65EE90
loc_5f6f57:
inc esi
add ebp, 014h
cmp esi, 7
jl near ptr loc_5f6ec0
mov eax, dword ptr [edi + 02A8h]
test eax, eax
je short loc_5f6fa2
test ebx, ebx
je short loc_5f6f76
cmp eax, ebx
jne short loc_5f6fa2
loc_5f6f76:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 024h], 1
je short loc_5f6f9a
push edi
mov ecx, eax
call near ptr CTask_86F8FC__constructor
jmp short loc_5f6f9c
loc_5f6f9a:
xor eax, eax
loc_5f6f9c:
mov dword ptr [edi + 02ACh], eax
loc_5f6fa2:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
