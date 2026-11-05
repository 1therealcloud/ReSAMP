.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_591a60
public loc_591a7b
public loc_591a87
public loc_591aa0
public loc_591ac4
public loc_591ac8
public loc_591ae7
public loc_591b02
public loc_591b0a
.text segment byte public use32 'CODE'
sub_591a60:
push ecx
mov eax, dword ptr [esp + 010h]
cmp eax, 3
push ebx
push ebp
push esi
mov ebx, 1
push edi
mov dword ptr [esp + 010h], ebx
je short loc_591a7b
test eax, eax
jne short loc_591a87
loc_591a7b:
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov ebx, dword ptr [esp + 010h]
loc_591a87:
cmp eax, 3
je short loc_591ac8
cmp eax, 1
je short loc_591ac8
mov edi, dword ptr [ecx + 014h]
mov eax, dword ptr [esp + 01Ch]
movzx ebp, byte ptr [edi + 2]
mov esi, dword ptr [esp + 018h]
loc_591aa0:
cmp esi, ebp
jge short loc_591ac4
movzx edx, byte ptr [edi + 3]
cmp eax, edx
jge short loc_591ac4
test esi, esi
jl short loc_591ac4
test eax, eax
jl short loc_591ac4
mov edx, esi
imul edx, edx, 01Eh
add edx, eax
movzx edx, byte ptr [edx + ecx*1 + 068h]
test edx, edx
je short loc_591b0a
loc_591ac4:
add eax, ebx
jmp short loc_591aa0
loc_591ac8:
mov edx, dword ptr [esp + 018h]
mov edi, dword ptr [ecx + 014h]
movzx ebp, byte ptr [edi + 2]
mov eax, edx
imul edx, edx, 01Eh
mov esi, ebx
mov ebx, dword ptr [esp + 01Ch]
imul esi, esi, 01Eh
add edx, ebx
lea ecx, [edx + ecx*1 + 068h]
loc_591ae7:
cmp eax, ebp
jge short loc_591b02
movzx edx, byte ptr [edi + 3]
cmp ebx, edx
jge short loc_591b02
test eax, eax
jl short loc_591b02
test ebx, ebx
jl short loc_591b02
movzx edx, byte ptr [ecx]
test edx, edx
je short loc_591b0a
loc_591b02:
add eax, dword ptr [esp + 010h]
add ecx, esi
jmp short loc_591ae7
loc_591b0a:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
