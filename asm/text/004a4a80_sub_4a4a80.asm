.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4a4a80
public loc_4a4af0
public loc_4a4b1a
public loc_4a4b22
.text segment byte public use32 'CODE'
sub_4a4a80:
push ebx
push esi
mov esi, dword ptr [esp + 020h]
mov al, 0FFh
push edi
mov edi, ecx
mov ecx, 03DCCCCCDh
mov byte ptr [esi], al
mov byte ptr [esi + 1], al
mov byte ptr [esi + 2], al
mov byte ptr [esi + 3], al
xor eax, eax
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 010h], ecx
mov edx, 03F000000h
mov ecx, 0BF000000h
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], edx
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], edx
mov dword ptr [esi + 028h], ecx
mov byte ptr [esi + 036h], al
mov byte ptr [esi + 037h], al
mov byte ptr [esi + 078h], al
mov byte ptr [esi + 034h], al
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 079h], al
mov byte ptr [esi + 07Ah], al
mov byte ptr [esi + 07Bh], 0FFh
movsx ebx, byte ptr [edi + 9]
cmp ebx, dword ptr [edi]
jge short loc_4a4b22
push ebp
mov ebp, dword ptr [esp + 020h]
jmp short loc_4a4af0
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_4a4af0:
mov eax, dword ptr [edi + 4]
mov ecx, dword ptr [eax + ebx*4]
mov ax, word ptr [ecx + 4]
test ah, 0C0h
je short loc_4a4b1a
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [ecx]
push esi
push eax
mov eax, dword ptr [esp + 024h]
push ebp
push eax
mov eax, dword ptr [esp + 028h]
push eax
mov eax, dword ptr [esp + 028h]
push eax
call dword ptr [edx + 8]
loc_4a4b1a:
mov eax, dword ptr [edi]
inc ebx
cmp ebx, eax
jl short loc_4a4af0
pop ebp
loc_4a4b22:
pop edi
pop esi
pop ebx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
