.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f23d:near
public sub_78003b
public loc_78005b
public loc_780093
public loc_7800a2
public loc_7800b4
public loc_7800e4
public loc_7800e6
public loc_780145
public loc_780147
public loc_780163
public loc_78016f
public loc_78017b
public loc_78017d
public loc_78017e
public loc_780184
.text segment byte public use32 'CODE'
sub_78003b:
push ebp
mov ebp, esp
sub esp, 0Ch
push esi
mov esi, dword ptr [ebp + 010h]
push edi
xor edi, edi
cmp esi, edi
jne short loc_78005b
cmp dword ptr [ebp + 014h], edi
jne short loc_78005b
mov eax, 08876086Ch
jmp near ptr loc_78017e
loc_78005b:
mov ecx, dword ptr [ebp + 8]
lea eax, [ebp - 0Ch]
push eax
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 4]
push eax
push dword ptr [ebp + 0Ch]
call near ptr sub_77f23d
cmp eax, edi
jl near ptr loc_78017e
cmp esi, edi
push ebx
je near ptr loc_78016f
mov eax, dword ptr [ebp + 014h]
cmp eax, edi
jne short loc_780093
mov dword ptr [ebp + 010h], 1
jmp short loc_7800a2
loc_780093:
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebp - 0Ch]
cmp eax, ecx
mov dword ptr [ebp + 010h], eax
jb short loc_7800a2
mov dword ptr [ebp + 010h], ecx
loc_7800a2:
cmp dword ptr [ebp + 010h], edi
mov dword ptr [ebp + 0Ch], edi
jbe near ptr loc_78016f
mov edx, dword ptr [ebp - 8]
mov ebx, dword ptr [ebp - 4]
loc_7800b4:
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 8]
cmp dword ptr [ebx], eax
jae near ptr loc_780184
cmp dword ptr [ebx + 010h], eax
jae near ptr loc_780184
push 0Ch
xor eax, eax
pop ecx
mov edi, esi
rep stosd
mov ecx, dword ptr [ebx]
test ecx, ecx
mov edi, dword ptr [ebp + 8]
je short loc_7800e4
mov eax, dword ptr [edi + 0Ch]
add eax, ecx
jmp short loc_7800e6
loc_7800e4:
xor eax, eax
loc_7800e6:
mov dword ptr [esi], eax
movzx eax, word ptr [ebx + 4]
mov dword ptr [esi + 4], eax
movzx eax, word ptr [ebx + 6]
mov dword ptr [esi + 8], eax
movzx eax, word ptr [ebx + 8]
mov dword ptr [esi + 0Ch], eax
movzx eax, word ptr [edx]
mov dword ptr [esi + 010h], eax
movzx eax, word ptr [edx + 2]
mov dword ptr [esi + 014h], eax
movzx eax, word ptr [edx + 4]
mov dword ptr [esi + 018h], eax
movzx eax, word ptr [edx + 6]
mov dword ptr [esi + 01Ch], eax
movzx eax, word ptr [edx + 8]
mov dword ptr [esi + 020h], eax
movzx eax, word ptr [edx + 0Ah]
mov dword ptr [esi + 024h], eax
mov eax, dword ptr [esi + 01Ch]
imul eax, dword ptr [esi + 020h]
imul eax, dword ptr [esi + 018h]
shl eax, 2
mov dword ptr [esi + 028h], eax
mov ecx, dword ptr [ebx + 010h]
test ecx, ecx
je short loc_780145
mov eax, dword ptr [edi + 0Ch]
add eax, ecx
jmp short loc_780147
loc_780145:
xor eax, eax
loc_780147:
mov dword ptr [esi + 02Ch], eax
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_780163
add ebx, 014h
mov dword ptr [ebp - 4], ebx
mov edx, dword ptr [ebx + 0Ch]
add esi, 030h
add edx, dword ptr [edi + 0Ch]
mov dword ptr [ebp - 8], edx
loc_780163:
inc dword ptr [ebp + 0Ch]
cmp dword ptr [ebp + 0Ch], eax
jb near ptr loc_7800b4
loc_78016f:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_78017b
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr [eax], ecx
loc_78017b:
xor eax, eax
loc_78017d:
pop ebx
loc_78017e:
pop edi
pop esi
leave
ret 010h
loc_780184:
mov eax, 088760B59h
jmp short loc_78017d
.text ends
end
