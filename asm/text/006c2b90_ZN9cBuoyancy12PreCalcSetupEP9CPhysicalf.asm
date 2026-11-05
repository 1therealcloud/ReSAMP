.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity11GetColModelEv:near
extern fOne:byte
extern unk_858b1c:byte
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_858c98:byte
extern unk_858cc4:byte
extern unk_858ee8:byte
extern unk_858f14:byte
extern unk_8595f0:byte
extern unk_859918:byte
extern unk_859994:byte
extern unk_862e1c:byte
extern unk_863264:byte
extern unk_87124c:byte
extern unk_871654:byte
extern unk_871658:byte
extern unk_87165c:byte
extern unk_871660:byte
public _ZN9cBuoyancy12PreCalcSetupEP9CPhysicalf
public loc_6c2bbc
public loc_6c2bc2
public loc_6c2c2a
public loc_6c2c4d
public loc_6c2c56
public loc_6c2c59
public loc_6c2c70
public loc_6c2c8a
public loc_6c2cb9
public loc_6c2cd1
public loc_6c2ce8
public loc_6c2cf6
public loc_6c2d25
public loc_6c2d33
public loc_6c2d60
public loc_6c2da3
public loc_6c2ddb
public loc_6c2de1
public loc_6c2e72
public loc_6c2eb1
public loc_6c2eda
public loc_6c2edc
public loc_6c2f2c
public loc_6c2f2f
public loc_6c2f68
public loc_6c2f8c
.text segment byte public use32 'CODE'
_ZN9cBuoyancy12PreCalcSetupEP9CPhysicalf:
sub esp, 010h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 024h]
mov esi, ecx
mov cl, byte ptr [edi + 036h]
and cl, 7
xor al, al
cmp cl, 2
jne short loc_6c2bbc
cmp dword ptr [edi + 0590h], 5
jne short loc_6c2bbc
mov byte ptr [esi + 0BAh], 1
jmp short loc_6c2bc2
loc_6c2bbc:
mov byte ptr [esi + 0BAh], al
loc_6c2bc2:
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, eax
mov ebp, dword ptr [edx]
lea ecx, [esi + 07Ch]
mov ebx, ecx
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [ebx + 4], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [ebx + 8], edx
add eax, 0Ch
mov ebp, dword ptr [eax]
lea edx, [esi + 070h]
mov ebx, edx
mov dword ptr [ebx], ebp
mov ebp, dword ptr [eax + 4]
mov dword ptr [ebx + 4], ebp
mov eax, dword ptr [eax + 8]
mov dword ptr [ebx + 8], eax
mov al, byte ptr [esi + 0BAh]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
db 0Fh,084h,02Bh,01h,00h,00h ; je 0x6c2d33
movsx eax, word ptr [edi + 022h]
add eax, 0FFFFFE42h
cmp eax, 095h
db 0Fh,087h,09h,01h,00h,00h ; ja 0x6c2d25
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6c2f8c]
dd offset loc_6c2f8c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6c2f68]
dd offset loc_6c2f68
loc_6c2c2a:
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_8595f0]
fstp dword ptr [esi + 074h]
fld dword ptr [esi + 080h]
fmul dword ptr ds:[unk_871660]
fstp dword ptr [esi + 080h]
jmp near ptr loc_6c2de1
loc_6c2c4d:
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_858c20]
loc_6c2c56:
fstp dword ptr [esi + 074h]
loc_6c2c59:
fld dword ptr [esi + 080h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 080h]
jmp near ptr loc_6c2de1
loc_6c2c70:
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_859918]
fstp dword ptr [esi + 074h]
fld dword ptr [esi + 080h]
fmul dword ptr ds:[unk_87165c]
jmp short loc_6c2cd1
loc_6c2c8a:
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_858f14]
fstp dword ptr [esi + 074h]
fld dword ptr [esi + 080h]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esi + 080h]
fld dword ptr [esi + 084h]
fsub dword ptr ds:[unk_858c24]
jmp near ptr loc_6c2ddb
loc_6c2cb9:
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_859918]
fstp dword ptr [esi + 074h]
fld dword ptr [esi + 080h]
fmul dword ptr ds:[unk_858c20]
loc_6c2cd1:
fstp dword ptr [esi + 080h]
fld dword ptr [esi + 084h]
fsub dword ptr ds:[unk_858cc4]
jmp near ptr loc_6c2ddb
loc_6c2ce8:
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_858f14]
jmp near ptr loc_6c2c56
loc_6c2cf6:
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_8595f0]
fstp dword ptr [esi + 074h]
fld dword ptr [esi + 080h]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esi + 080h]
fld dword ptr [esi + 084h]
fsub dword ptr ds:[unk_858b1c]
jmp near ptr loc_6c2ddb
loc_6c2d25:
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_87124c]
jmp near ptr loc_6c2c56
loc_6c2d33:
mov ax, word ptr [edi + 022h]
cmp ax, 01A1h
jne short loc_6c2d60
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_863264]
fstp dword ptr [esi + 074h]
fld dword ptr [esi + 080h]
fmul dword ptr ds:[unk_858ee8]
fstp dword ptr [esi + 080h]
jmp near ptr loc_6c2de1
loc_6c2d60:
cmp ax, 01CCh
jne short loc_6c2da3
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_871658]
fstp dword ptr [esi + 080h]
fld dword ptr [esi + 074h]
fmul dword ptr ds:[unk_859994]
fstp dword ptr [esi + 074h]
fld dword ptr [edx]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [edx]
fld dword ptr [ecx]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [ecx]
fld dword ptr [esi + 084h]
fsub dword ptr ds:[unk_858b1c]
jmp short loc_6c2ddb
loc_6c2da3:
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_6c2de1
cmp dword ptr [edi + 0594h], 3
jne short loc_6c2de1
fld dword ptr [esi + 074h]
fchs
fstp dword ptr [esi + 080h]
fld dword ptr [esi + 084h]
fmul dword ptr ds:[unk_871654]
fstp dword ptr [esi + 078h]
fld dword ptr [esi + 084h]
fmul dword ptr ds:[unk_862e1c]
loc_6c2ddb:
fstp dword ptr [esi + 084h]
loc_6c2de1:
fld dword ptr [edx]
fsub dword ptr [ecx]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
fld dword ptr [esi + 074h]
mov ecx, dword ptr [esp + 010h]
fsub dword ptr [esi + 080h]
mov dword ptr [esi + 09Ch], ecx
fmul dword ptr ds:[unk_858b8c]
fst dword ptr [esi + 0A0h]
fld dword ptr [esi + 078h]
fsub dword ptr [esi + 084h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
fcomp dword ptr [esp + 010h]
mov dword ptr [esi + 0A4h], edx
fnstsw ax
test ah, 041h
jne short loc_6c2e72
fld dword ptr [esp + 024h]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6c2e72
fld dword ptr ds:[fOne]
mov eax, 03F800000h
fdiv dword ptr [esp + 024h]
mov dword ptr [esi + 0B0h], eax
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esi + 0A8h]
fmul st(0), st(1)
fstp dword ptr [esi + 0ACh]
jmp short loc_6c2eda
loc_6c2e72:
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_6c2eb1
fcom dword ptr [esp + 024h]
fnstsw ax
test ah, 041h
jne short loc_6c2eb1
fdivr dword ptr ds:[fOne]
mov eax, 03F800000h
mov dword ptr [esi + 0ACh], eax
fld dword ptr [esp + 010h]
fmul st(0), st(1)
fstp dword ptr [esi + 0A8h]
fmul dword ptr [esp + 024h]
fstp dword ptr [esi + 0B0h]
jmp short loc_6c2edc
loc_6c2eb1:
fld dword ptr ds:[fOne]
mov eax, 03F800000h
fdiv dword ptr [esp + 010h]
mov dword ptr [esi + 0A8h], eax
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esi + 0ACh]
fmul dword ptr [esp + 024h]
fstp dword ptr [esi + 0B0h]
loc_6c2eda:
fstp st(0)
loc_6c2edc:
mov dword ptr [esi + 088h], eax
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
lea eax, [esi + 0C0h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov byte ptr [esi + 098h], bl
mov dword ptr [esi + 0BCh], ebx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [edi + 014h]
cmp eax, ebx
je short loc_6c2f2c
add eax, 030h
jmp short loc_6c2f2f
loc_6c2f2c:
lea eax, [edi + 4]
loc_6c2f2f:
mov ecx, dword ptr [eax]
fld dword ptr [esi + 068h]
fadd dword ptr [esi + 064h]
mov edx, esi
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
fstp dword ptr [esi + 064h]
mov dword ptr [edx + 8], eax
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esp + 028h]
pop edi
mov dword ptr [esi + 058h], ebx
mov dword ptr [esi + 05Ch], ebx
mov dword ptr [esi + 060h], ecx
mov dword ptr [esi + 06Ch], edx
pop esi
pop ebp
pop ebx
add esp, 010h
ret 8
nop
loc_6c2f68:
dd offset loc_6c2c4d
dd offset loc_6c2c2a
dd offset loc_6c2c59
dd offset loc_6c2c70
dd offset loc_6c2c8a
dd offset loc_6c2cb9
dd offset loc_6c2ce8
dd offset loc_6c2cf6
dd offset loc_6c2d25
loc_6c2f8c:
db 00h,08h,08h,08h,08h,08h,01h,02h,03h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,04h,05h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,06h,08h,08h,08h,08h,08h,08h,08h,08h,02h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h,08h
db 08h,08h,08h,08h,08h,07h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
