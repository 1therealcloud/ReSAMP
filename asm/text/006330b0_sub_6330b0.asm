.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern sub_5f8620:near
extern sub_5f8650:near
extern sub_5f86f0:near
extern unk_c09950:byte
public sub_6330b0
public loc_633123
public loc_633127
public loc_63315b
public loc_633171
public loc_633197
.text segment byte public use32 'CODE'
sub_6330b0:
push ecx
push ebx
push ebp
push esi
mov ebx, ecx
mov esi, dword ptr [ebx + 0Ch]
imul esi, esi, 02D4h
push edi
mov edi, dword ptr [esp + 018h]
add esi, offset unk_c09950
push edi
mov ecx, esi
call near ptr sub_5f8620
push edi
mov ecx, esi
mov ebp, eax
call near ptr sub_5f8650
mov ecx, dword ptr [edi + 047Ch]
push eax
add ecx, 4
mov dword ptr [esp + 014h], eax
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov ecx, eax
mov eax, dword ptr [ebx + 020h]
test eax, eax
mov dword ptr [esp + 018h], ecx
je short loc_633123
cmp ebp, eax
jne short loc_633127
test ecx, ecx
jne short loc_633123
push eax
push edi
mov ecx, esi
call near ptr sub_5f86f0
pop edi
pop esi
pop ebp
mov dword ptr [ebx + 020h], 0
mov dword ptr [ebx + 024h], 0FFFFFFFFh
pop ebx
pop ecx
ret 4
loc_633123:
cmp ebp, eax
je short loc_633197
loc_633127:
mov ecx, dword ptr [ebx + 024h]
mov eax, dword ptr [edi + 047Ch]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
je short loc_63315b
mov ecx, dword ptr [ebx + 024h]
mov eax, dword ptr [edi + 047Ch]
push ecx
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov edx, dword ptr [eax]
push 0
push 0
push edi
mov ecx, eax
call dword ptr [edx + 018h]
loc_63315b:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_633171
mov eax, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
je short loc_633197
loc_633171:
test ebp, ebp
mov esi, dword ptr [esp + 010h]
mov dword ptr [ebx + 020h], ebp
mov dword ptr [ebx + 024h], esi
je short loc_633197
mov edx, dword ptr [ebp]
mov edi, dword ptr [edi + 047Ch]
mov ecx, ebp
call dword ptr [edx + 4]
push esi
push eax
lea ecx, [edi + 4]
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_633197:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
db 090h
.text ends
end
