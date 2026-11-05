.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fOne:byte
extern unk_859a44:byte
extern unk_85a778:byte
extern unk_bb3e00:byte
public sub_4a1780
.text segment byte public use32 'CODE'
sub_4a1780:
sub esp, 01Ch
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_85a778]
fld dword ptr ds:[unk_859a44]
fadd st(0), st(1)
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
fstp dword ptr [esp + 02Ch]
call near ptr __ftol2
and eax, 0FFh
fld dword ptr [eax*4 + unk_bb3e00]
mov eax, dword ptr [esp + 028h]
fld dword ptr ds:[fOne]
mov ecx, dword ptr [esp + 024h]
fsub dword ptr [esp + 02Ch]
fld st(0)
fmul dword ptr [eax]
fmul dword ptr [eax + 4]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [eax + 8]
fmul dword ptr [eax]
fmul st(0), st(1)
fstp dword ptr [esp + 4]
fld st(0)
fmul dword ptr [eax + 8]
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
fld st(1)
fmul dword ptr [eax]
fstp dword ptr [esp + 0Ch]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 8]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 028h]
fld dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fmul st(0), st(2)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fmul st(0), st(2)
fadd dword ptr [esp + 02Ch]
fstp dword ptr [esp + 018h]
fstp st(0)
fld dword ptr [eax]
mov eax, dword ptr [esp + 020h]
fld st(0)
fmul st(0), st(1)
fmul st(0), st(2)
fadd dword ptr [esp + 02Ch]
fmul dword ptr [ecx]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr [esp + 028h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 8]
fadd dword ptr [esp + 4]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [eax]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 028h]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
fmul dword ptr [ecx]
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 0Ch]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fstp dword ptr [eax + 4]
fld dword ptr [esp + 4]
fsub dword ptr [esp + 8]
fmul dword ptr [ecx]
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 010h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fstp dword ptr [eax + 8]
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
