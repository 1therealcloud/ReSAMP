.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCoronas8aCoronasE:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c3e064:byte
extern unk_c3e070:byte
public _ZN8CCoronas17UpdateCoronaCoorsEjRK7CVectorff
public loc_6fc4e6
public loc_6fc4f1
public loc_6fc530
public loc_6fc545
public loc_6fc571
.text segment byte public use32 'CODE'
_ZN8CCoronas17UpdateCoronaCoorsEjRK7CVectorff:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
push esi
push edi
je short loc_6fc4e6
add eax, 030h
mov edi, eax
mov esi, eax
mov edx, eax
jmp short loc_6fc4f1
loc_6fc4e6:
mov eax, offset unk_b6f02c
mov edi, eax
mov esi, eax
mov edx, eax
loc_6fc4f1:
mov ecx, dword ptr [esp + 010h]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [esi + 4]
fsub dword ptr [ecx + 4]
fmulp st(1), st(0)
fld dword ptr [edi]
fsub dword ptr [ecx]
fld dword ptr [eax]
fsub dword ptr [ecx]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fcompp
fnstsw ax
test ah, 5
jnp short loc_6fc571
mov edx, dword ptr [esp + 0Ch]
xor eax, eax
jmp short loc_6fc530
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_6fc530:
movzx esi, ax
imul esi, esi, 03Ch
cmp dword ptr [esi + unk_c3e064], edx
je short loc_6fc545
inc eax
db 066h,03Dh,040h,00h ; cmp ax, 0x40
jb short loc_6fc530
loc_6fc545:
db 066h,03Dh,040h,00h ; cmp ax, 0x40
je short loc_6fc571
mov esi, dword ptr [ecx]
movzx eax, ax
imul eax, eax, 03Ch
lea edx, [eax + _ZN8CCoronas8aCoronasE]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + unk_c3e070], edx
loc_6fc571:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
