.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aBkgd:byte
extern aInvalidBackgro:byte
extern sub_7d2be0:near
extern sub_7d2e10:near
extern sub_7d2e30:near
extern sub_7d3510:near
extern sub_7da8c0:near
public sub_7dc760
public loc_7dc78e
public loc_7dc7aa
public loc_7dc82c
public loc_7dc904
.text segment byte public use32 'CODE'
sub_7dc760:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
sub esp, 8
cmp eax, 3
push esi
mov esi, dword ptr [esp + 010h]
jne near ptr loc_7dc82c
mov ax, word ptr [esi + 0118h]
test ax, ax
jne short loc_7dc78e
test byte ptr [esi + 01E0h], 1
jne short loc_7dc7aa
loc_7dc78e:
movzx dx, byte ptr [ecx]
cmp dx, ax
jbe short loc_7dc7aa
push offset aInvalidBackgro
push esi
call near ptr sub_7d3510
add esp, 8
pop esi
add esp, 8
ret
loc_7dc7aa:
mov al, byte ptr [ecx]
lea ecx, [esp + 014h]
push 1
push ecx
mov byte ptr [esp + 0Ch], al
call near ptr sub_7da8c0
lea edx, [esp + 01Ch]
push 4
push edx
push esi
call near ptr sub_7d2be0
push 4
push offset aBkgd
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aBkgd
push esi
call near ptr sub_7d2e30
lea eax, [esp + 034h]
push 1
push eax
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 040h]
push 1
push ecx
push esi
call near ptr sub_7d2be0
mov edx, dword ptr [esi + 0110h]
add esp, 048h
lea eax, [esp + 014h]
push edx
push eax
call near ptr sub_7da8c0
lea ecx, [esp + 01Ch]
push 4
push ecx
push esi
call near ptr sub_7d2be0
add esp, 014h
pop esi
add esp, 8
ret
loc_7dc82c:
test al, 2
push 4
je near ptr loc_7dc904
xor eax, eax
mov byte ptr [esp + 01Bh], 6
mov ax, word ptr [ecx + 2]
mov edx, eax
mov byte ptr [esp + 9], al
xor eax, eax
mov ax, word ptr [ecx + 4]
shr edx, 8
mov byte ptr [esp + 8], dl
mov edx, eax
mov byte ptr [esp + 0Bh], al
xor eax, eax
mov ax, word ptr [ecx + 6]
shr edx, 8
mov byte ptr [esp + 0Ah], dl
mov ecx, eax
lea edx, [esp + 018h]
mov byte ptr [esp + 0Dh], al
shr ecx, 8
xor al, al
push edx
push esi
mov byte ptr [esp + 014h], cl
mov byte ptr [esp + 020h], al
mov byte ptr [esp + 021h], al
mov byte ptr [esp + 022h], al
call near ptr sub_7d2be0
push 4
push offset aBkgd
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aBkgd
push esi
call near ptr sub_7d2e30
lea eax, [esp + 02Ch]
push 6
push eax
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 038h]
push 6
push ecx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov edx, eax
mov ecx, eax
shr edx, 018h
mov byte ptr [esp + 014h], dl
mov edx, eax
mov byte ptr [esp + 017h], al
lea eax, [esp + 014h]
push 4
push eax
shr ecx, 010h
shr edx, 8
push esi
mov byte ptr [esp + 021h], cl
mov byte ptr [esp + 022h], dl
call near ptr sub_7d2be0
add esp, 0Ch
pop esi
add esp, 8
ret
loc_7dc904:
xor eax, eax
mov byte ptr [esp + 01Bh], 2
mov ax, word ptr [ecx + 8]
mov edx, eax
mov byte ptr [esp + 9], al
xor al, al
mov byte ptr [esp + 018h], al
mov byte ptr [esp + 019h], al
mov byte ptr [esp + 01Ah], al
lea eax, [esp + 018h]
shr edx, 8
push eax
push esi
mov byte ptr [esp + 010h], dl
call near ptr sub_7d2be0
push 4
push offset aBkgd
push esi
call near ptr sub_7d2be0
push esi
call near ptr sub_7d2e10
push 4
push offset aBkgd
push esi
call near ptr sub_7d2e30
lea ecx, [esp + 02Ch]
push 2
push ecx
push esi
call near ptr sub_7d2e30
lea edx, [esp + 038h]
push 2
push edx
push esi
call near ptr sub_7d2be0
mov eax, dword ptr [esi + 0110h]
add esp, 040h
mov ecx, eax
mov edx, eax
shr ecx, 018h
shr edx, 010h
mov byte ptr [esp + 014h], cl
mov byte ptr [esp + 015h], dl
mov ecx, eax
lea edx, [esp + 014h]
push 4
push edx
shr ecx, 8
push esi
mov byte ptr [esp + 022h], cl
mov byte ptr [esp + 023h], al
call near ptr sub_7d2be0
add esp, 0Ch
pop esi
add esp, 8
ret
db 090h,090h,090h,090h
.text ends
end
