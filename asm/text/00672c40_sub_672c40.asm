.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8700A8__m20:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
public sub_672c40
public loc_672c81
.text segment byte public use32 'CODE'
sub_672c40:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
push ebx
call near ptr CTask_8700A8__m20
mov edi, eax
test edi, edi
jne short loc_672c81
mov eax, dword ptr [ebx + 047Ch]
push edi
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov esi, eax
test esi, esi
je short loc_672c81
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
cmp eax, 03F9h
jne short loc_672c81
mov edx, dword ptr [esi]
push edi
push 1
push ebx
mov ecx, esi
call dword ptr [edx + 018h]
loc_672c81:
mov eax, edi
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
