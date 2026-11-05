.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CMessages20InsertStringInStringEPtS0_
public loc_69e073
public loc_69e07a
public loc_69e081
public loc_69e08a
public loc_69e0a0
public loc_69e0d0
public loc_69e0eb
public loc_69e0f4
public loc_69e0f9
public loc_69e127
public loc_69e146
public loc_69e149
.text segment byte public use32 'CODE'
_ZN9CMessages20InsertStringInStringEPtS0_:
sub esp, 0194h
push ebx
mov ebx, dword ptr [esp + 019Ch]
test ebx, ebx
je near ptr loc_69e149
mov edx, dword ptr [esp + 01A0h]
test edx, edx
je near ptr loc_69e149
push ebp
push esi
xor ecx, ecx
xor ebp, ebp
cmp byte ptr [ebx], 0
push edi
mov eax, ebx
je short loc_69e07a
loc_69e073:
inc ecx
inc eax
cmp byte ptr [eax], 0
jne short loc_69e073
loc_69e07a:
cmp byte ptr [edx], 0
mov eax, edx
je short loc_69e08a
loc_69e081:
mov dl, byte ptr [eax + 1]
inc ebp
inc eax
test dl, dl
jne short loc_69e081
loc_69e08a:
lea esi, [ecx + ebp*1]
xor edi, edi
xor eax, eax
test si, si
mov dword ptr [esp + 010h], esi
jbe short loc_69e0f9
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69e0a0:
movzx ecx, di
mov dl, byte ptr [ecx + ebx*1]
add ecx, ebx
cmp dl, 07Eh
jne short loc_69e0eb
cmp byte ptr [ecx + 1], 061h
jne short loc_69e0eb
cmp byte ptr [ecx + 2], dl
jne short loc_69e0eb
add edi, 3
test bp, bp
jbe short loc_69e0f4
mov ecx, dword ptr [esp + 01ACh]
movzx esi, bp
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_69e0d0:
mov bl, byte ptr [ecx]
movzx edx, ax
inc eax
inc ecx
dec esi
mov byte ptr [esp + edx*1 + 014h], bl
jne short loc_69e0d0
mov ebx, dword ptr [esp + 01A8h]
mov esi, dword ptr [esp + 010h]
jmp short loc_69e0f4
loc_69e0eb:
movzx ecx, ax
inc eax
mov byte ptr [esp + ecx*1 + 014h], dl
inc edi
loc_69e0f4:
cmp ax, si
jb short loc_69e0a0
loc_69e0f9:
movzx edx, ax
xor eax, eax
test si, si
mov byte ptr [esp + edx*1 + 014h], 0
jbe short loc_69e127
movzx eax, si
mov ecx, eax
mov edx, ecx
shr ecx, 2
lea esi, [esp + 014h]
mov edi, ebx
rep movsd
mov ecx, edx
and ecx, 3
cmp ax, 0190h
rep movsb
jae short loc_69e146
loc_69e127:
mov ecx, 0190h
sub ecx, eax
movzx ecx, cx
movzx edi, ax
mov edx, ecx
shr ecx, 2
add edi, ebx
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
loc_69e146:
pop edi
pop esi
pop ebp
loc_69e149:
pop ebx
add esp, 0194h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
