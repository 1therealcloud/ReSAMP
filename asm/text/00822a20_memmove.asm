.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _memmove
public loc_822a40
public loc_822a5c
public loc_822a74
public loc_822a7c
public loc_822a90
public loc_822abc
public loc_822ae0
public loc_822b00
public loc_822b20
public loc_822b28
public loc_822b30
public loc_822b38
public loc_822b40
public loc_822b48
public loc_822b50
public loc_822b63
public loc_822b6c
public loc_822b7c
public loc_822b84
public loc_822b90
public loc_822ba4
public loc_822bbc
public loc_822be4
public loc_822bf0
public loc_822c08
public loc_822c1c
public loc_822c40
public loc_822c68
public loc_822cb8
public loc_822cbc
public loc_822cc4
public loc_822ccc
public loc_822cd4
public loc_822cdc
public loc_822ce4
public loc_822cec
public loc_822cff
public loc_822d08
public loc_822d18
public loc_822d20
public loc_822d30
public loc_822d44
.text segment byte public use32 'CODE'
_memmove:
push ebp
mov ebp, esp
push edi
push esi
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp + 8]
mov eax, ecx
mov edx, ecx
add eax, esi
cmp edi, esi
jbe short loc_822a40
cmp edi, eax
db 0Fh,082h,07Ch,01h,00h,00h ; jb 0x822bbc
loc_822a40:
test edi, 3
db 075h,014h ; jne 0x822a5c
shr ecx, 2
and edx, 3
cmp ecx, 8
db 072h,029h ; jb 0x822a7c
rep movsd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822b6c]
dd offset loc_822b6c
loc_822a5c:
mov eax, edi
mov edx, 3
sub ecx, 4
db 072h,0Ch ; jb 0x822a74
and eax, 3
add ecx, eax
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x822a80]
dd offset _memmove+96
loc_822a74:
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x822b7c]
dd offset loc_822b7c
nop
loc_822a7c:
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x822b00]
dd offset loc_822b00
nop
dd offset loc_822a90
dd offset loc_822abc
dd offset loc_822ae0
loc_822a90:
and edx, ecx
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov al, byte ptr [esi + 1]
mov byte ptr [edi + 1], al
mov al, byte ptr [esi + 2]
shr ecx, 2
mov byte ptr [edi + 2], al
add esi, 3
add edi, 3
cmp ecx, 8
db 072h,0CCh ; jb 0x822a7c
rep movsd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822b6c]
dd offset loc_822b6c
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_822abc:
and edx, ecx
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov al, byte ptr [esi + 1]
shr ecx, 2
mov byte ptr [edi + 1], al
add esi, 2
add edi, 2
cmp ecx, 8
db 072h,0A6h ; jb 0x822a7c
rep movsd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822b6c]
dd offset loc_822b6c
nop
loc_822ae0:
and edx, ecx
mov al, byte ptr [esi]
mov byte ptr [edi], al
add esi, 1
shr ecx, 2
add edi, 1
cmp ecx, 8
db 072h,088h ; jb 0x822a7c
rep movsd
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822b6c]
dd offset loc_822b6c
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_822b00:
dd offset loc_822b63
dd offset loc_822b50
dd offset loc_822b48
dd offset loc_822b40
dd offset loc_822b38
dd offset loc_822b30
dd offset loc_822b28
dd offset loc_822b20
loc_822b20:
mov eax, dword ptr [esi + ecx*4 - 01Ch]
mov dword ptr [edi + ecx*4 - 01Ch], eax
loc_822b28:
mov eax, dword ptr [esi + ecx*4 - 018h]
mov dword ptr [edi + ecx*4 - 018h], eax
loc_822b30:
mov eax, dword ptr [esi + ecx*4 - 014h]
mov dword ptr [edi + ecx*4 - 014h], eax
loc_822b38:
mov eax, dword ptr [esi + ecx*4 - 010h]
mov dword ptr [edi + ecx*4 - 010h], eax
loc_822b40:
mov eax, dword ptr [esi + ecx*4 - 0Ch]
mov dword ptr [edi + ecx*4 - 0Ch], eax
loc_822b48:
mov eax, dword ptr [esi + ecx*4 - 8]
mov dword ptr [edi + ecx*4 - 8], eax
loc_822b50:
mov eax, dword ptr [esi + ecx*4 - 4]
mov dword ptr [edi + ecx*4 - 4], eax
lea eax, [ecx*4]
add esi, eax
add edi, eax
loc_822b63:
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822b6c]
dd offset loc_822b6c
mov edi, edi
loc_822b6c:
dd offset loc_822b7c
dd offset loc_822b84
dd offset loc_822b90
dd offset loc_822ba4
loc_822b7c:
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_822b84:
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_822b90:
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov al, byte ptr [esi + 1]
mov byte ptr [edi + 1], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_822ba4:
mov al, byte ptr [esi]
mov byte ptr [edi], al
mov al, byte ptr [esi + 1]
mov byte ptr [edi + 1], al
mov al, byte ptr [esi + 2]
mov byte ptr [edi + 2], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_822bbc:
lea esi, [ecx + esi*1 - 4]
lea edi, [ecx + edi*1 - 4]
test edi, 3
db 075h,024h ; jne 0x822bf0
shr ecx, 2
and edx, 3
cmp ecx, 8
db 072h,0Dh ; jb 0x822be4
std
rep movsd
cld
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822d08]
dd offset loc_822d08
mov edi, edi
loc_822be4:
neg ecx
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x822cb8]
dd offset loc_822cb8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_822bf0:
mov eax, edi
mov edx, 3
cmp ecx, 4
db 072h,0Ch ; jb 0x822c08
and eax, 3
sub ecx, eax
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x822c0c]
dd offset _memmove+492
loc_822c08:
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x822d08]
dd offset loc_822d08
nop
dd offset loc_822c1c
dd offset loc_822c40
dd offset loc_822c68
loc_822c1c:
mov al, byte ptr [esi + 3]
and edx, ecx
mov byte ptr [edi + 3], al
sub esi, 1
shr ecx, 2
sub edi, 1
cmp ecx, 8
db 072h,0B2h ; jb 0x822be4
std
rep movsd
cld
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822d08]
dd offset loc_822d08
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_822c40:
mov al, byte ptr [esi + 3]
and edx, ecx
mov byte ptr [edi + 3], al
mov al, byte ptr [esi + 2]
shr ecx, 2
mov byte ptr [edi + 2], al
sub esi, 2
sub edi, 2
cmp ecx, 8
db 072h,088h ; jb 0x822be4
std
rep movsd
cld
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822d08]
dd offset loc_822d08
nop
loc_822c68:
mov al, byte ptr [esi + 3]
and edx, ecx
mov byte ptr [edi + 3], al
mov al, byte ptr [esi + 2]
mov byte ptr [edi + 2], al
mov al, byte ptr [esi + 1]
shr ecx, 2
mov byte ptr [edi + 1], al
sub esi, 3
sub edi, 3
cmp ecx, 8
db 0Fh,082h,056h,0FFh,0FFh,0FFh ; jb 0x822be4
std
rep movsd
cld
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822d08]
dd offset loc_822d08
db 08Dh,049h,00h ; lea ecx, [ecx]
dd offset loc_822cbc
dd offset loc_822cc4
dd offset loc_822ccc
dd offset loc_822cd4
dd offset loc_822cdc
dd offset loc_822ce4
dd offset loc_822cec
loc_822cb8:
dd offset loc_822cff
loc_822cbc:
mov eax, dword ptr [esi + ecx*4 + 01Ch]
mov dword ptr [edi + ecx*4 + 01Ch], eax
loc_822cc4:
mov eax, dword ptr [esi + ecx*4 + 018h]
mov dword ptr [edi + ecx*4 + 018h], eax
loc_822ccc:
mov eax, dword ptr [esi + ecx*4 + 014h]
mov dword ptr [edi + ecx*4 + 014h], eax
loc_822cd4:
mov eax, dword ptr [esi + ecx*4 + 010h]
mov dword ptr [edi + ecx*4 + 010h], eax
loc_822cdc:
mov eax, dword ptr [esi + ecx*4 + 0Ch]
mov dword ptr [edi + ecx*4 + 0Ch], eax
loc_822ce4:
mov eax, dword ptr [esi + ecx*4 + 8]
mov dword ptr [edi + ecx*4 + 8], eax
loc_822cec:
mov eax, dword ptr [esi + ecx*4 + 4]
mov dword ptr [edi + ecx*4 + 4], eax
lea eax, [ecx*4]
add esi, eax
add edi, eax
loc_822cff:
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x822d08]
dd offset loc_822d08
mov edi, edi
loc_822d08:
dd offset loc_822d18
dd offset loc_822d20
dd offset loc_822d30
dd offset loc_822d44
loc_822d18:
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_822d20:
mov al, byte ptr [esi + 3]
mov byte ptr [edi + 3], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_822d30:
mov al, byte ptr [esi + 3]
mov byte ptr [edi + 3], al
mov al, byte ptr [esi + 2]
mov byte ptr [edi + 2], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
nop
loc_822d44:
mov al, byte ptr [esi + 3]
mov byte ptr [edi + 3], al
mov al, byte ptr [esi + 2]
mov byte ptr [edi + 2], al
mov al, byte ptr [esi + 1]
mov byte ptr [edi + 1], al
mov eax, dword ptr [ebp + 8]
pop esi
pop edi
leave
ret
.text ends
end
