.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CTask__contains:near
extern sub_5f86f0:near
extern unk_c09950:byte
public CTask_86E22C__m18
public loc_632eef
public loc_632ef6
public loc_632f16
public loc_632f1d
public loc_632f1e
.text segment byte public use32 'CODE'
CTask_86E22C__m18:
cmp dword ptr [esp + 8], 2
push ebx
mov ebx, dword ptr [esp + 8]
push esi
mov esi, ecx
jne short loc_632f1e
mov eax, dword ptr [esi + 018h]
push edi
mov edi, dword ptr [esi + 0Ch]
imul edi, edi, 02D4h
add edi, offset unk_c09950
test eax, eax
je short loc_632ef6
push eax
call near ptr _CPool_CTask__contains
add esp, 4
test al, al
je short loc_632eef
mov eax, dword ptr [esi + 018h]
push eax
push ebx
mov ecx, edi
call near ptr sub_5f86f0
loc_632eef:
mov dword ptr [esi + 018h], 0
loc_632ef6:
mov eax, dword ptr [esi + 020h]
test eax, eax
je short loc_632f1d
push eax
call near ptr _CPool_CTask__contains
add esp, 4
test al, al
je short loc_632f16
mov ecx, dword ptr [esi + 020h]
push ecx
push ebx
mov ecx, edi
call near ptr sub_5f86f0
loc_632f16:
mov dword ptr [esi + 020h], 0
loc_632f1d:
pop edi
loc_632f1e:
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push eax
mov eax, dword ptr [esp + 014h]
push eax
push ebx
call dword ptr [edx + 018h]
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
