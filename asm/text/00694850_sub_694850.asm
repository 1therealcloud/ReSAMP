.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b18:byte
extern unk_858c84:byte
public sub_694850
.text segment byte public use32 'CODE'
sub_694850:
sub esp, 8
mov eax, ecx
mov dword ptr [eax], 0BF800000h
mov ecx, 03F800000h
mov dword ptr [eax + 080h], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 0Ch], ecx
fld dword ptr [eax + 080h]
fstp dword ptr [eax + 014h]
xor ecx, ecx
mov dword ptr [eax + 010h], ecx
fld dword ptr [eax + 080h]
fchs
mov dword ptr [eax + 01Ch], ecx
fstp dword ptr [eax + 018h]
mov edx, dword ptr [eax + 080h]
mov dword ptr [eax + 020h], edx
mov dword ptr [eax + 024h], ecx
fld dword ptr [eax + 080h]
fchs
fld st(0)
fxch st(1)
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 02Ch], edx
fstp dword ptr [eax + 028h]
fld dword ptr [eax + 080h]
mov dword ptr [eax + 030h], ecx
fchs
fstp dword ptr [eax + 034h]
fld dword ptr [eax + 080h]
fld dword ptr [eax + 080h]
fchs
fxch st(1)
fstp dword ptr [eax + 038h]
fstp dword ptr [eax + 03Ch]
fld dword ptr [eax + 080h]
mov dword ptr [eax + 044h], ecx
fchs
fstp dword ptr [eax + 040h]
mov edx, dword ptr [eax + 080h]
mov dword ptr [eax + 048h], edx
mov dword ptr [eax + 04Ch], ecx
fld dword ptr [eax + 080h]
fadd dword ptr ds:[unk_858c84]
mov dword ptr [eax + 050h], ecx
fchs
fstp dword ptr [eax + 054h]
fld dword ptr [eax + 080h]
fadd dword ptr ds:[unk_858c84]
fchs
fld st(0)
fxch st(1)
fstp dword ptr [esp + 4]
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 05Ch], edx
fstp dword ptr [eax + 058h]
fld dword ptr [eax + 080h]
fadd dword ptr ds:[unk_858c84]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fchs
fxch st(1)
fstp dword ptr [eax + 060h]
fstp dword ptr [eax + 064h]
fld dword ptr [eax + 080h]
mov dword ptr [eax + 068h], ecx
fadd dword ptr ds:[unk_858c84]
fmul dword ptr ds:[unk_858b18]
fstp dword ptr [eax + 06Ch]
fld dword ptr [eax + 080h]
fchs
fld dword ptr [eax + 080h]
fadd dword ptr ds:[unk_858c84]
fmul dword ptr ds:[unk_858b18]
fxch st(1)
fstp dword ptr [eax + 070h]
fstp dword ptr [eax + 074h]
fld dword ptr [eax + 080h]
fld dword ptr [eax + 080h]
fadd dword ptr ds:[unk_858c84]
fmul dword ptr ds:[unk_858b18]
fxch st(1)
fstp dword ptr [eax + 078h]
fstp dword ptr [eax + 07Ch]
add esp, 8
ret
db 090h
.text ends
end
