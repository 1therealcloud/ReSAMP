.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d75a0
public loc_7d75f8
public loc_7d7608
public loc_7d7626
public loc_7d7630
public loc_7d7646
public loc_7d764e
public loc_7d767a
public loc_7d7689
public loc_7d769e
public loc_7d76be
public loc_7d76d4
public loc_7d76e1
public loc_7d7700
public loc_7d770d
public loc_7d773a
public loc_7d7744
public loc_7d7758
.text segment byte public use32 'CODE'
sub_7d75a0:
mov edx, dword ptr [esp + 4]
sub esp, 010h
mov al, byte ptr [edx + 8]
push ebx
push ebp
push esi
cmp al, 3
push edi
db 0Fh,084h,084h,01h,00h,00h ; je 0x7d773a
mov ebp, dword ptr [edx]
mov esi, dword ptr [esp + 02Ch]
xor ecx, ecx
mov dword ptr [esp + 024h], 0
mov cl, byte ptr [edx + 9]
test al, 2
je short loc_7d75f8
xor eax, eax
xor ebx, ebx
mov al, byte ptr [esi]
mov bl, byte ptr [esi + 1]
mov edi, eax
mov eax, ecx
sub eax, edi
mov edi, ecx
sub edi, ebx
xor ebx, ebx
mov bl, byte ptr [esi + 2]
mov dword ptr [esp + 014h], edi
mov edi, ecx
sub edi, ebx
mov dword ptr [esp + 018h], edi
mov edi, 3
jmp short loc_7d7608
loc_7d75f8:
xor eax, eax
mov al, byte ptr [esi + 3]
mov edi, eax
mov eax, ecx
sub eax, edi
mov edi, 1
loc_7d7608:
mov bl, byte ptr [edx + 8]
mov dword ptr [esp + 010h], eax
test bl, 4
je short loc_7d7626
xor eax, eax
mov al, byte ptr [esi + 4]
mov esi, ecx
sub esi, eax
mov dword ptr [esp + edi*4 + 010h], esi
mov eax, dword ptr [esp + 010h]
inc edi
loc_7d7626:
xor esi, esi
test edi, edi
db 0Fh,08Eh,0Ah,01h,00h,00h ; jle 0x7d773a
loc_7d7630:
mov ebx, dword ptr [esp + esi*4 + 010h]
test ebx, ebx
jg short loc_7d7646
mov dword ptr [esp + esi*4 + 010h], 0
mov eax, dword ptr [esp + 010h]
jmp short loc_7d764e
loc_7d7646:
mov dword ptr [esp + 024h], 1
loc_7d764e:
inc esi
cmp esi, edi
jl short loc_7d7630
cmp word ptr [esp + 024h], 0
db 0Fh,084h,0DBh,00h,00h,00h ; je 0x7d773a
lea esi, [ecx - 2]
cmp esi, 0Eh
db 0Fh,087h,0CFh,00h,00h,00h ; ja 0x7d773a
xor ecx, ecx
db 08Ah,08Eh ; mov cl, byte ptr [esi + 0x7d7758]
dd offset loc_7d7758
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7d7744]
dd offset loc_7d7744
loc_7d767a:
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [esp + 028h]
test edx, edx
jbe near ptr loc_7d773a
loc_7d7689:
mov cl, byte ptr [eax]
shr cl, 1
and cl, 055h
mov byte ptr [eax], cl
inc eax
dec edx
jne short loc_7d7689
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7d769e:
mov edi, dword ptr [edx + 4]
mov edx, 0F0h
mov ecx, eax
mov ebx, 0Fh
sar edx, cl
mov esi, dword ptr [esp + 028h]
sar ebx, cl
and dl, 0F0h
or dl, bl
test edi, edi
jbe short loc_7d773a
loc_7d76be:
mov bl, byte ptr [esi]
mov cl, al
shr bl, cl
and bl, dl
mov byte ptr [esi], bl
inc esi
dec edi
jne short loc_7d76be
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7d76d4:
imul ebp, edi
mov esi, dword ptr [esp + 028h]
xor ebx, ebx
test ebp, ebp
jbe short loc_7d773a
loc_7d76e1:
mov eax, ebx
xor edx, edx
div edi
mov al, byte ptr [esi]
mov cl, byte ptr [esp + edx*4 + 010h]
shr al, cl
inc esi
inc ebx
cmp ebx, ebp
mov byte ptr [esi - 1], al
jb short loc_7d76e1
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7d7700:
imul ebp, edi
mov esi, dword ptr [esp + 028h]
xor ebx, ebx
test ebp, ebp
jbe short loc_7d773a
loc_7d770d:
mov eax, ebx
xor edx, edx
div edi
movzx ax, byte ptr [esi]
movzx cx, byte ptr [esi + 1]
shl eax, 8
add eax, ecx
mov cx, word ptr [esp + edx*4 + 010h]
shr ax, cl
xor edx, edx
inc esi
inc esi
inc ebx
cmp ebx, ebp
mov dl, ah
mov byte ptr [esi - 2], dl
mov byte ptr [esi - 1], al
jb short loc_7d770d
loc_7d773a:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
mov edi, edi
loc_7d7744:
dd offset loc_7d767a
dd offset loc_7d769e
dd offset loc_7d76d4
dd offset loc_7d7700
dd offset loc_7d773a
loc_7d7758:
db 00h,04h,01h,04h,04h,04h,02h,04h,04h,04h,04h,04h,04h,04h,03h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
