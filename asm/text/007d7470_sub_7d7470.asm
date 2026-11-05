.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d7470
public loc_7d74c9
public loc_7d74df
public loc_7d74e4
public loc_7d74f5
public loc_7d751b
public loc_7d7531
public loc_7d7534
public loc_7d753a
public loc_7d755c
public loc_7d7572
public loc_7d7573
public loc_7d7577
public loc_7d757b
public loc_7d7599
.text segment byte public use32 'CODE'
sub_7d7470:
mov edx, dword ptr [esp + 4]
mov al, byte ptr [edx + 9]
cmp al, 8
jae near ptr loc_7d7599
push ebx
and eax, 0FFh
push ebp
push esi
mov esi, dword ptr [edx]
dec eax
push edi
je near ptr loc_7d753a
dec eax
je short loc_7d74f5
sub eax, 2
jne near ptr loc_7d757b
mov ecx, dword ptr [esp + 018h]
lea eax, [esi - 1]
mov edi, eax
and eax, 1
shr edi, 1
shl eax, 2
add edi, ecx
lea ebp, [esi + ecx*1 - 1]
mov ecx, eax
mov eax, 4
sub eax, ecx
test esi, esi
jbe near ptr loc_7d757b
mov dword ptr [esp + 018h], esi
loc_7d74c9:
mov bl, byte ptr [edi]
mov cl, al
shr bl, cl
and bl, 0Fh
cmp eax, 4
mov byte ptr [ebp], bl
jne short loc_7d74df
xor eax, eax
dec edi
jmp short loc_7d74e4
loc_7d74df:
mov eax, 4
loc_7d74e4:
mov ecx, dword ptr [esp + 018h]
dec ebp
dec ecx
mov dword ptr [esp + 018h], ecx
jne short loc_7d74c9
jmp near ptr loc_7d757b
loc_7d74f5:
mov ecx, dword ptr [esp + 018h]
lea eax, [esi - 1]
mov edi, eax
and eax, 3
shr edi, 2
add eax, eax
add edi, ecx
lea ebp, [esi + ecx*1 - 1]
mov ecx, eax
mov eax, 6
sub eax, ecx
test esi, esi
jbe short loc_7d757b
mov edx, esi
loc_7d751b:
mov bl, byte ptr [edi]
mov cl, al
shr bl, cl
and bl, 3
cmp eax, 6
mov byte ptr [ebp], bl
jne short loc_7d7531
xor eax, eax
dec edi
jmp short loc_7d7534
loc_7d7531:
add eax, 2
loc_7d7534:
dec ebp
dec edx
jne short loc_7d751b
jmp short loc_7d7577
loc_7d753a:
mov eax, dword ptr [esp + 018h]
lea ecx, [esi - 1]
mov edi, ecx
and ecx, 7
shr edi, 3
add edi, eax
lea ebp, [esi + eax*1 - 1]
mov eax, 7
sub eax, ecx
test esi, esi
jbe short loc_7d757b
mov edx, esi
loc_7d755c:
mov bl, byte ptr [edi]
mov cl, al
shr bl, cl
and bl, 1
cmp eax, 7
mov byte ptr [ebp], bl
jne short loc_7d7572
xor eax, eax
dec edi
jmp short loc_7d7573
loc_7d7572:
inc eax
loc_7d7573:
dec ebp
dec edx
jne short loc_7d755c
loc_7d7577:
mov edx, dword ptr [esp + 014h]
loc_7d757b:
mov al, byte ptr [edx + 0Ah]
pop edi
mov cl, al
and eax, 0FFh
shl cl, 3
imul eax, esi
pop esi
pop ebp
mov byte ptr [edx + 9], 8
mov byte ptr [edx + 0Bh], cl
mov dword ptr [edx + 4], eax
pop ebx
loc_7d7599:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
