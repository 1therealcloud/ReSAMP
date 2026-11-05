.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __rwD3D9PixelToRGB
public loc_7ff091
public loc_7ff0e4
public loc_7ff0ef
public loc_7ff110
public loc_7ff142
public loc_7ff156
public loc_7ff15a
public loc_7ff17e
public loc_7ff19d
public loc_7ff1b6
public loc_7ff1df
public loc_7ff211
public loc_7ff23a
.text segment byte public use32 'CODE'
__rwD3D9PixelToRGB:
mov eax, dword ptr [esp + 0Ch]
sub esp, 8
test ah, 020h
je short loc_7ff091
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
mov eax, 1
mov dword ptr [edx], ecx
add esp, 8
ret
loc_7ff091:
and eax, 0F00h
cmp eax, 0400h
jg near ptr loc_7ff19d
je near ptr loc_7ff17e
cmp eax, 0100h
je near ptr loc_7ff142
cmp eax, 0200h
je short loc_7ff110
cmp eax, 0300h
jne near ptr loc_7ff1b6
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax]
mov ecx, eax
and ecx, 0F000h
cmp ecx, 0F000h
mov ecx, dword ptr [esp + 0Ch]
jne short loc_7ff0e4
mov byte ptr [ecx + 3], 0FFh
jmp short loc_7ff0ef
loc_7ff0e4:
mov edx, eax
shr edx, 8
and dl, 0F0h
mov byte ptr [ecx + 3], dl
loc_7ff0ef:
mov edx, eax
shr edx, 4
and dl, 0F0h
mov byte ptr [ecx], dl
mov dl, al
and dl, 0F0h
shl al, 4
mov byte ptr [ecx + 2], al
mov byte ptr [ecx + 1], dl
mov eax, 1
add esp, 8
ret
loc_7ff110:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax]
mov byte ptr [ecx + 3], 0FFh
mov edx, eax
shr edx, 8
and dl, 0F8h
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 3
and dl, 0FCh
shl al, 3
mov byte ptr [ecx + 2], al
mov byte ptr [ecx + 1], dl
mov eax, 1
add esp, 8
ret
loc_7ff142:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax]
test ah, ah
jns short loc_7ff156
mov byte ptr [ecx + 3], 0FFh
jmp short loc_7ff15a
loc_7ff156:
mov byte ptr [ecx + 3], 0
loc_7ff15a:
mov edx, eax
shr edx, 7
and dl, 0F8h
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 2
and dl, 0F8h
shl al, 3
mov byte ptr [ecx + 2], al
mov byte ptr [ecx + 1], dl
mov eax, 1
add esp, 8
ret
loc_7ff17e:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax]
mov byte ptr [ecx + 3], 0FFh
mov byte ptr [ecx], al
mov byte ptr [ecx + 1], al
mov byte ptr [ecx + 2], al
mov eax, 1
add esp, 8
ret
loc_7ff19d:
cmp eax, 0500h
je near ptr loc_7ff23a
cmp eax, 0600h
je short loc_7ff211
cmp eax, 0A00h
je short loc_7ff1df
loc_7ff1b6:
push 08000000Dh
mov dword ptr [esp + 4], 1
call near ptr _Z8_rwerroriz
lea ecx, [esp + 4]
mov dword ptr [esp + 8], eax
push ecx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
add esp, 8
ret
loc_7ff1df:
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [edx]
mov byte ptr [ecx + 3], 0FFh
mov edx, eax
shr edx, 7
and dl, 0F8h
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 2
and dl, 0F8h
shl al, 3
mov byte ptr [ecx + 2], al
mov byte ptr [ecx + 1], dl
mov eax, 1
add esp, 8
ret
loc_7ff211:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax]
mov byte ptr [ecx + 3], 0FFh
mov edx, eax
mov byte ptr [ecx + 2], al
shr edx, 010h
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 8
mov byte ptr [ecx + 1], dl
mov eax, 1
add esp, 8
ret
loc_7ff23a:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [eax]
mov edx, eax
mov byte ptr [ecx + 2], al
shr edx, 010h
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 8
shr eax, 018h
mov byte ptr [ecx + 3], al
mov byte ptr [ecx + 1], dl
mov eax, 1
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
