.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___dtold
public loc_832dab
public loc_832db2
public loc_832dca
public loc_832dd3
public loc_832def
public loc_832e0e
public loc_832e17
.text segment byte public use32 'CODE'
___dtold:
push ebp
mov ebp, esp
push ecx
mov edx, dword ptr [ebp + 0Ch]
xor eax, eax
mov ax, word ptr [edx + 6]
push ebx
push esi
push edi
mov edi, 07FFh
mov esi, 080000000h
mov dword ptr [ebp - 4], esi
mov ecx, eax
shr ecx, 4
and eax, 08000h
and ecx, edi
mov dword ptr [ebp + 0Ch], eax
mov eax, dword ptr [edx + 4]
mov edx, dword ptr [edx]
movzx ebx, cx
and eax, 0FFFFFh
test ebx, ebx
je short loc_832db2
cmp ebx, edi
je short loc_832dab
lea edi, [ecx + 03C00h]
jmp short loc_832dd3
loc_832dab:
mov edi, 07FFFh
jmp short loc_832dd3
loc_832db2:
xor ebx, ebx
cmp eax, ebx
jne short loc_832dca
cmp edx, ebx
jne short loc_832dca
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax + 4], ebx
mov dword ptr [eax], ebx
mov word ptr [eax + 8], bx
jmp short loc_832e17
loc_832dca:
lea edi, [ecx + 03C01h]
mov dword ptr [ebp - 4], ebx
loc_832dd3:
mov ecx, edx
shr ecx, 015h
shl eax, 0Bh
or ecx, eax
or ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ebp + 8]
shl edx, 0Bh
db 085h,0CEh ; test esi, ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax], edx
jne short loc_832e0e
loc_832def:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov ebx, ecx
shl edx, 1
shr ebx, 01Fh
or edx, ebx
add ecx, ecx
add edi, 0FFFFh
db 085h,0D6h ; test esi, edx
mov dword ptr [eax + 4], edx
mov dword ptr [eax], ecx
je short loc_832def
loc_832e0e:
mov ecx, dword ptr [ebp + 0Ch]
or ecx, edi
mov word ptr [eax + 8], cx
loc_832e17:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
