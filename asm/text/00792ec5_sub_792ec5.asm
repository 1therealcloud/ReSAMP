.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_792ec5
public loc_792ee1
public loc_792f09
public loc_792f17
public loc_792f37
public loc_792f3b
public loc_792f40
public loc_792f44
public loc_792f48
public loc_792f4a
public loc_792f4b
public loc_792f54
public loc_792f5e
public loc_792f65
public loc_792f83
public loc_792f8e
public loc_792fb0
public loc_792fc7
public loc_792fc9
public loc_792fd0
public loc_792fe8
.text segment byte public use32 'CODE'
sub_792ec5:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov ebx, ecx
xor edi, edi
test esi, esi
mov dword ptr [ebp - 4], ebx
jne short loc_792ee1
xor eax, eax
db 0E9h,0E8h,00h,00h,00h ; jmp 0x792fc9
loc_792ee1:
mov eax, dword ptr [esi + 4]
dec eax
db 0Fh,084h,0A3h,00h,00h,00h ; je 0x792f8e
sub eax, 4
db 0Fh,084h,08Fh,00h,00h,00h ; je 0x792f83
dec eax
dec eax
db 074h,066h ; je 0x792f5e
dec eax
je short loc_792f17
dec eax
dec eax
db 0Fh,085h,0C4h,00h,00h,00h ; jne 0x792fc7
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 020h]
loc_792f09:
mov ecx, ebx
call near ptr sub_792ec5
mov edi, eax
db 0E9h,0B0h,00h,00h,00h ; jmp 0x792fc7
loc_792f17:
mov edi, dword ptr [esi + 01Ch]
imul edi, dword ptr [esi + 018h]
mov esi, dword ptr [esi + 014h]
cmp esi, 01Ch
push 3
pop ecx
db 077h,022h ; ja 0x792f4b
db 0Fh,0B6h,086h ; movzx eax, byte ptr [esi + 0x792fe8]
dd offset loc_792fe8
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x792fd0]
dd offset loc_792fd0
loc_792f37:
xor ecx, ecx
jmp short loc_792f4b
loc_792f3b:
xor ecx, ecx
inc ecx
jmp short loc_792f4b
loc_792f40:
push 2
jmp short loc_792f4a
loc_792f44:
push 4
jmp short loc_792f4a
loc_792f48:
push 5
loc_792f4a:
pop ecx
loc_792f4b:
test edi, edi
jbe short loc_792fc7
mov eax, dword ptr [ebp + 0Ch]
mov edx, edi
loc_792f54:
mov dword ptr [eax], ecx
add eax, 010h
dec edx
jne short loc_792f54
jmp short loc_792fc7
loc_792f5e:
xor ebx, ebx
cmp dword ptr [esi + 014h], ebx
jbe short loc_792fc7
loc_792f65:
mov ecx, dword ptr [ebp - 4]
mov eax, edi
shl eax, 4
add eax, dword ptr [ebp + 0Ch]
push eax
push dword ptr [esi + 010h]
db 0E8h,04Ch,0FFh,0FFh,0FFh ; call 0x792ec5
add edi, eax
inc ebx
cmp ebx, dword ptr [esi + 014h]
jb short loc_792f65
jmp short loc_792fc7
loc_792f83:
push dword ptr [ebp + 0Ch]
push dword ptr [esi + 018h]
db 0E9h,07Bh,0FFh,0FFh,0FFh ; jmp 0x792f09
loc_792f8e:
cmp dword ptr [esi + 4], 1
jne short loc_792fb0
mov eax, edi
shl eax, 4
add eax, dword ptr [ebp + 0Ch]
mov ecx, ebx
push eax
push dword ptr [esi + 8]
db 0E8h,01Eh,0FFh,0FFh,0FFh ; call 0x792ec5
mov esi, dword ptr [esi + 0Ch]
add edi, eax
test esi, esi
jne short loc_792f8e
loc_792fb0:
test esi, esi
je short loc_792fc7
mov eax, edi
shl eax, 4
add eax, dword ptr [ebp + 0Ch]
mov ecx, ebx
push eax
push esi
db 0E8h,00h,0FFh,0FFh,0FFh ; call 0x792ec5
add edi, eax
loc_792fc7:
mov eax, edi
loc_792fc9:
pop edi
pop esi
pop ebx
leave
ret 8
loc_792fd0:
dd offset loc_792f37
dd offset loc_792f3b
dd offset loc_792f40
dd offset loc_792f4b
dd offset loc_792f48
dd offset loc_792f44
loc_792fe8:
db 00h,01h,01h,01h,01h,02h,02h,02h,02h,03h,03h,03h,03h,04h,04h,04h
db 04h,04h,04h,04h,05h,05h,05h,05h,05h,04h,04h,04h,04h
.text ends
end
