.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f85a0:near
extern unk_c09950:byte
public sub_633010
public loc_63305b
public loc_63306c
public loc_633098
.text segment byte public use32 'CODE'
sub_633010:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
mov ebp, dword ptr [esi + 8]
imul ecx, ecx, 02D4h
push edi
add ecx, offset unk_c09950
push ebx
call near ptr sub_5f85a0
mov edi, eax
test edi, edi
jne short loc_63305b
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
push 1
push ebx
call dword ptr [eax + 018h]
test al, al
je short loc_633098
pop edi
xor eax, eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], 0C8h
pop esi
pop ebp
pop ebx
ret 4
loc_63305b:
cmp edi, dword ptr [esi + 018h]
jne short loc_63306c
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, dword ptr [esi + 01Ch]
je short loc_633098
loc_63306c:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push ebx
call dword ptr [eax + 018h]
test al, al
je short loc_633098
mov dword ptr [esi + 018h], edi
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
pop edi
pop esi
pop ebp
pop ebx
ret 4
loc_633098:
pop edi
pop esi
mov eax, ebp
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
