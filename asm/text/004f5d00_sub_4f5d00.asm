.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
extern unk_858ca4:byte
extern unk_8cbc40:byte
extern unk_8cbc44:byte
extern unk_8cbc4c:byte
extern unk_8cbc68:byte
extern unk_8cbc78:byte
extern unk_8cbca8:byte
extern unk_b6b9d8:byte
extern unk_b6ba38:byte
extern unk_b6ba3c:byte
extern unk_b6ba44:byte
extern unk_b6ba54:byte
extern unk_b6ba64:byte
public sub_4f5d00
public loc_4f5d16
public loc_4f5d2e
public loc_4f5d4b
public loc_4f5d5c
public loc_4f5d6e
public loc_4f5d82
public loc_4f5d94
public loc_4f5db1
public loc_4f5dc0
public loc_4f5dc4
public loc_4f5dd6
public loc_4f5dec
public loc_4f5e2a
public loc_4f5e30
.text segment byte public use32 'CODE'
sub_4f5d00:
movsx eax, word ptr [esp + 8]
dec eax
cmp eax, 4
db 0Fh,087h,0B1h,00h,00h,00h ; ja 0x4f5dc0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4f5e30]
dd offset loc_4f5e30
loc_4f5d16:
fld dword ptr ds:[unk_b6ba64]
mov eax, dword ptr [esp + 4]
fmul dword ptr [eax + 03Ch]
fadd dword ptr ds:[unk_8cbca8]
jmp near ptr loc_4f5dc4
loc_4f5d2e:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 010h]
cmp word ptr [edx + 022h], 01C9h
jne short loc_4f5d4b
fld dword ptr ds:[unk_8cbc78]
fsub dword ptr ds:[unk_858ca4]
jmp short loc_4f5dc4
loc_4f5d4b:
fld dword ptr ds:[unk_b6ba44]
fmul dword ptr [eax + 02Ch]
fadd dword ptr ds:[unk_8cbc78]
jmp short loc_4f5dc4
loc_4f5d5c:
mov al, byte ptr [ecx + 0B0h]
test al, al
je short loc_4f5d6e
fld dword ptr ds:[unk_b6ba3c]
jmp short loc_4f5dc4
loc_4f5d6e:
fld dword ptr ds:[unk_b6ba54]
fmul dword ptr [ecx + 0ACh]
fadd dword ptr ds:[unk_b6b9d8]
jmp short loc_4f5dc4
loc_4f5d82:
mov al, byte ptr [ecx + 0B0h]
test al, al
je short loc_4f5d94
fld dword ptr ds:[unk_b6ba3c]
jmp short loc_4f5dc4
loc_4f5d94:
movzx eax, byte ptr [ecx + 0AAh]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_b6ba38]
fadd dword ptr ds:[unk_8cbc68]
jmp short loc_4f5dc4
loc_4f5db1:
mov edx, dword ptr [esp + 4]
push 2
push edx
db 0E8h,043h,0FFh,0FFh,0FFh ; call 0x4f5d00
ret 8
loc_4f5dc0:
fld dword ptr [esp + 8]
loc_4f5dc4:
mov eax, dword ptr [ecx + 4]
test byte ptr [eax + 042Bh], 040h
je short loc_4f5dd6
fsub dword ptr ds:[unk_8cbc44]
loc_4f5dd6:
mov edx, dword ptr [eax + 04C8h]
fadd dword ptr [ecx + 0A0h]
test edx, edx
je short loc_4f5dec
fadd dword ptr ds:[unk_8cbc40]
loc_4f5dec:
mov al, byte ptr [ecx + 0244h]
test al, al
je short loc_4f5e2a
fld dword ptr [ecx + 0248h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jp short loc_4f5e2a
fld dword ptr [ecx + 0248h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_4f5e2a
fld dword ptr ds:[unk_8cbc4c]
fmul dword ptr [ecx + 0248h]
faddp st(1), st(0)
loc_4f5e2a:
ret 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f5e30:
dd offset loc_4f5d16
dd offset loc_4f5d2e
dd offset loc_4f5d5c
dd offset loc_4f5d82
dd offset loc_4f5db1
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
