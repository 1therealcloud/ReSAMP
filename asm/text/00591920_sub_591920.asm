.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_591920
public loc_59194a
public loc_591952
public loc_591960
public loc_591980
public loc_5919c0
public loc_5919d1
public loc_5919f0
public loc_591a05
public loc_591a33
public loc_591a46
.text segment byte public use32 'CODE'
sub_591920:
sub esp, 0Ch
mov edx, dword ptr [esp + 018h]
cmp edx, 3
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 1
je short loc_59194a
test edx, edx
jne short loc_591952
loc_59194a:
mov dword ptr [esp + 014h], 0FFFFFFFFh
loc_591952:
cmp edx, 3
je short loc_5919d1
cmp edx, 1
je short loc_5919d1
mov ebp, dword ptr [esp + 024h]
loc_591960:
mov eax, dword ptr [esp + 02Ch]
xor ebx, ebx
test eax, eax
jle short loc_5919c0
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esi + 014h]
movzx ecx, byte ptr [eax + 2]
mov edi, edx
imul edi, edi, 01Eh
add edi, ebp
lea esi, [edi + esi*1 + 068h]
loc_591980:
cmp edx, ecx
jge near ptr loc_591a46
movzx edi, byte ptr [eax + 3]
cmp ebp, edi
jge near ptr loc_591a46
test edx, edx
jl near ptr loc_591a46
test ebp, ebp
jl near ptr loc_591a46
movzx edi, byte ptr [esi]
test edi, edi
jne near ptr loc_591a46
mov edi, dword ptr [esp + 02Ch]
inc ebx
add esi, 01Eh
inc edx
cmp ebx, edi
jl short loc_591980
mov esi, dword ptr [esp + 018h]
loc_5919c0:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
inc ecx
mov dword ptr [esp + 010h], ecx
add ebp, eax
jmp short loc_591960
loc_5919d1:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 014h]
imul eax, eax, 01Eh
mov edi, edx
imul edx, edx, 01Eh
mov dword ptr [esp + 020h], eax
lea ebx, [edx + esi*1 + 068h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5919f0:
mov ecx, dword ptr [esp + 02Ch]
xor ebp, ebp
test ecx, ecx
jle short loc_591a33
mov eax, dword ptr [esi + 014h]
movzx ecx, byte ptr [eax + 2]
mov edx, dword ptr [esp + 024h]
loc_591a05:
cmp edi, ecx
jge short loc_591a46
movzx esi, byte ptr [eax + 3]
cmp edx, esi
jge short loc_591a46
test edi, edi
jl short loc_591a46
test edx, edx
jl short loc_591a46
movzx esi, byte ptr [ebx + edx*1]
test esi, esi
jne short loc_591a46
mov esi, dword ptr [esp + 02Ch]
inc ebp
inc edx
cmp ebp, esi
jl short loc_591a05
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 020h]
loc_591a33:
mov ebp, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
inc ebp
add edi, edx
mov dword ptr [esp + 010h], ebp
add ebx, eax
jmp short loc_5919f0
loc_591a46:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
