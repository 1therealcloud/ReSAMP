.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e9300
public loc_7e9321
public loc_7e932f
public loc_7e933e
public loc_7e9357
public loc_7e93f0
public loc_7e93f4
public loc_7e9400
public loc_7e9423
.text segment byte public use32 'CODE'
sub_7e9300:
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
mov ecx, edi
and ecx, 0FFFFh
shr edi, 010h
test esi, esi
jne short loc_7e9321
pop edi
mov eax, 1
pop esi
ret
loc_7e9321:
push ebx
mov ebx, dword ptr [esp + 018h]
test ebx, ebx
jbe near ptr loc_7e9423
push ebp
loc_7e932f:
cmp ebx, 015B0h
mov eax, ebx
jb short loc_7e933e
mov eax, 015B0h
loc_7e933e:
sub ebx, eax
cmp eax, 010h
jl near ptr loc_7e93f0
mov ebp, eax
shr ebp, 4
mov edx, ebp
neg edx
shl edx, 4
add eax, edx
loc_7e9357:
xor edx, edx
mov dl, byte ptr [esi]
add esi, 010h
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 0Fh]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 0Eh]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 0Dh]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 0Ch]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 0Bh]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 0Ah]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 9]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 8]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 7]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 6]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 5]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 4]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 3]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 2]
add edi, ecx
add ecx, edx
xor edx, edx
mov dl, byte ptr [esi - 1]
add edi, ecx
add ecx, edx
add edi, ecx
dec ebp
jne near ptr loc_7e9357
loc_7e93f0:
test eax, eax
je short loc_7e9400
loc_7e93f4:
xor edx, edx
mov dl, byte ptr [esi]
add ecx, edx
inc esi
add edi, ecx
dec eax
jne short loc_7e93f4
loc_7e9400:
mov eax, ecx
xor edx, edx
mov ecx, 0FFF1h
div ecx
mov eax, edi
mov edi, 0FFF1h
mov ecx, edx
xor edx, edx
div edi
test ebx, ebx
mov edi, edx
ja near ptr loc_7e932f
pop ebp
loc_7e9423:
mov eax, edi
pop ebx
shl eax, 010h
pop edi
or eax, ecx
pop esi
ret
db 090h,090h
.text ends
end
