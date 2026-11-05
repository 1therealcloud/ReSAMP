.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f85a0:near
extern sub_5f86f0:near
extern unk_c09950:byte
public CTask_86E22C__m20
public loc_632f8c
.text segment byte public use32 'CODE'
CTask_86E22C__m20:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi + 0Ch]
mov eax, dword ptr [edi + 8]
imul esi, esi, 02D4h
push eax
add esi, offset unk_c09950
push ebx
mov ecx, esi
call near ptr sub_5f86f0
push ebx
mov ecx, esi
call near ptr sub_5f85a0
mov esi, eax
test esi, esi
je short loc_632f8c
mov dword ptr [edi + 018h], esi
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
mov dword ptr [edi + 01Ch], eax
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
pop edi
pop esi
pop ebx
ret 4
loc_632f8c:
mov dword ptr [edi + 018h], 0
mov dword ptr [edi + 01Ch], 0C8h
pop edi
pop esi
xor eax, eax
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
