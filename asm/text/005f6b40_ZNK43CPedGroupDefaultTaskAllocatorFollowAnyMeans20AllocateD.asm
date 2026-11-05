.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexFollowLeaderAnyMeans__ctor:near
extern CTask_8700D4__constructor:near
extern _ZN5CTasknwEj:near
extern __ftol2:near
extern _eh_handler_5f6b40:near
extern _rand:near
extern unk_858b14:byte
extern unk_859000:byte
extern unk_86fcb0:byte
extern unk_c196e8:byte
extern unk_c196ec:byte
public _ZNK43CPedGroupDefaultTaskAllocatorFollowAnyMeans20AllocateDefaultTasksEP9CPedGroupP4CPed
public loc_5f6b70
public loc_5f6b7e
public loc_5f6bc7
public loc_5f6bc9
public loc_5f6bd4
public loc_5f6bf1
public loc_5f6c49
public loc_5f6c4b
public loc_5f6c51
.text segment byte public use32 'CODE'
_ZNK43CPedGroupDefaultTaskAllocatorFollowAnyMeans20AllocateDefaultTasksEP9CPedGroupP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5f6b40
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
loc_5f6b70:
mov eax, dword ptr [edi]
test eax, eax
je short loc_5f6bd4
test ebp, ebp
je short loc_5f6b7e
cmp eax, ebp
jne short loc_5f6bd4
loc_5f6b7e:
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 0
je short loc_5f6bc7
mov ecx, dword ptr [esi + unk_c196e8]
fld dword ptr [esi + unk_c196ec]
mov dword ptr [esp + 010h], ecx
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [ebx + 028h]
lea edx, [esp + 010h]
push edx
push ecx
push ebx
mov ecx, eax
mov dword ptr [esp + 024h], 0
call near ptr CTaskComplexFollowLeaderAnyMeans__ctor
jmp short loc_5f6bc9
loc_5f6bc7:
xor eax, eax
loc_5f6bc9:
mov dword ptr [esp + 024h], 0FFFFFFFFh
mov dword ptr [edi + 4], eax
loc_5f6bd4:
add esi, 8
add edi, 014h
cmp esi, 038h
jl short loc_5f6b70
mov eax, dword ptr [ebx + 02A8h]
test eax, eax
je short loc_5f6c51
test ebp, ebp
je short loc_5f6bf1
cmp eax, ebp
jne short loc_5f6c51
loc_5f6bf1:
push 038h
call near ptr _ZN5CTasknwEj
mov esi, eax
add esp, 4
mov dword ptr [esp + 030h], esi
test esi, esi
mov dword ptr [esp + 024h], 1
je short loc_5f6c49
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
mov eax, dword ptr ds:[unk_86fcb0]
push eax
fmul dword ptr ds:[unk_858b14]
push 1
push 01388h
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov ecx, esi
push eax
push 4
call near ptr CTask_8700D4__constructor
jmp short loc_5f6c4b
loc_5f6c49:
xor eax, eax
loc_5f6c4b:
mov dword ptr [ebx + 02ACh], eax
loc_5f6c51:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 018h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
