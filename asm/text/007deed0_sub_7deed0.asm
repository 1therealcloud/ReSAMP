.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7deed0
public loc_7def1a
public loc_7def34
public loc_7def37
public loc_7def44
public loc_7def57
public loc_7def71
public loc_7def74
public loc_7def81
public loc_7def94
public loc_7def9c
public loc_7defa6
public loc_7defb0
public loc_7defbd
public loc_7defde
.text segment byte public use32 'CODE'
sub_7deed0:
push ebx
mov ebx, dword ptr [esp + 8]
cmp byte ptr [ebx + 9], 8
jne near ptr loc_7defde
cmp byte ptr [ebx + 0Ah], 1
jne near ptr loc_7defde
mov ecx, dword ptr [esp + 010h]
push ebp
push esi
dec ecx
push edi
je near ptr loc_7def81
dec ecx
je short loc_7def44
sub ecx, 2
jne near ptr loc_7defbd
mov esi, dword ptr [ebx]
mov edi, dword ptr [esp + 018h]
xor edx, edx
mov ebp, edi
test esi, esi
mov ecx, 4
jbe near ptr loc_7defbd
loc_7def1a:
mov al, byte ptr [ebp]
and eax, 0Fh
shl eax, cl
or edx, eax
test ecx, ecx
jne short loc_7def34
mov byte ptr [edi], dl
inc edi
mov ecx, 4
xor edx, edx
jmp short loc_7def37
loc_7def34:
sub ecx, 4
loc_7def37:
inc ebp
dec esi
jne short loc_7def1a
cmp ecx, 4
je short loc_7defbd
mov byte ptr [edi], dl
jmp short loc_7defbd
loc_7def44:
mov esi, dword ptr [ebx]
mov edi, dword ptr [esp + 018h]
xor edx, edx
mov ebp, edi
test esi, esi
mov ecx, 6
jbe short loc_7defbd
loc_7def57:
mov al, byte ptr [ebp]
and eax, 3
shl eax, cl
or edx, eax
test ecx, ecx
jne short loc_7def71
mov byte ptr [edi], dl
inc edi
mov ecx, 6
xor edx, edx
jmp short loc_7def74
loc_7def71:
sub ecx, 2
loc_7def74:
inc ebp
dec esi
jne short loc_7def57
cmp ecx, 6
je short loc_7defbd
mov byte ptr [edi], dl
jmp short loc_7defbd
loc_7def81:
mov edi, dword ptr [ebx]
mov esi, dword ptr [esp + 018h]
xor edx, edx
mov ebp, esi
test edi, edi
mov ecx, 080h
jbe short loc_7defbd
loc_7def94:
cmp byte ptr [ebp], 0
je short loc_7def9c
or edx, ecx
loc_7def9c:
inc ebp
cmp ecx, 1
jle short loc_7defa6
sar ecx, 1
jmp short loc_7defb0
loc_7defa6:
mov byte ptr [esi], dl
inc esi
mov ecx, 080h
xor edx, edx
loc_7defb0:
dec edi
jne short loc_7def94
cmp ecx, 080h
je short loc_7defbd
mov byte ptr [esi], dl
loc_7defbd:
mov al, byte ptr [esp + 01Ch]
pop edi
mov byte ptr [ebx + 9], al
imul byte ptr [ebx + 0Ah]
mov byte ptr [ebx + 0Bh], al
and eax, 0FFh
imul eax, dword ptr [ebx]
add eax, 7
pop esi
shr eax, 3
mov dword ptr [ebx + 4], eax
pop ebp
loc_7defde:
pop ebx
ret
.text ends
end
