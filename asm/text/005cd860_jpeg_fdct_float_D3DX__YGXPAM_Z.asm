.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86b7dc:byte
extern unk_86b7e0:byte
extern unk_86b7e4:byte
extern unk_86b7e8:byte
public ?jpeg_fdct_float@D3DX@@YGXPAM@Z
public loc_5cd870
public loc_5cd973
.text segment byte public use32 'CODE'
?jpeg_fdct_float@D3DX@@YGXPAM@Z:
mov edx, dword ptr [esp + 4]
sub esp, 0Ch
lea eax, [edx + 8]
mov ecx, 8
nop
loc_5cd870:
fld dword ptr [eax - 8]
fadd dword ptr [eax + 014h]
fld dword ptr [eax - 8]
fsub dword ptr [eax + 014h]
fld dword ptr [eax - 4]
fadd dword ptr [eax + 010h]
fld dword ptr [eax - 4]
fsub dword ptr [eax + 010h]
fld dword ptr [eax]
fadd dword ptr [eax + 0Ch]
fld dword ptr [eax]
fsub dword ptr [eax + 0Ch]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 8]
fadd dword ptr [eax + 4]
fld dword ptr [eax + 4]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 8]
fld st(0)
fadd st(0), st(6)
fxch st(6)
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(1)
fadd st(0), st(4)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fadd st(0), st(6)
fstp dword ptr [eax - 8]
fxch st(5)
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fstp dword ptr [eax + 8]
fstp st(4)
fxch st(1)
fsubrp st(3), st(0)
fxch st(2)
fadd dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7e8]
fxch st(2)
fld dword ptr [esp + 010h]
fadd st(0), st(3)
fstp dword ptr [eax]
fld dword ptr [esp + 010h]
fsub st(0), st(3)
fstp dword ptr [eax + 010h]
fstp st(2)
fld dword ptr [esp + 8]
fadd dword ptr [esp + 4]
fld st(2)
fadd st(0), st(2)
fld st(1)
fsub st(0), st(1)
fmul dword ptr ds:[unk_86b7e4]
fxch st(2)
fmul dword ptr ds:[unk_86b7e0]
fadd st(0), st(2)
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7dc]
fadd st(0), st(1)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
fld dword ptr [esp + 4]
fadd st(0), st(2)
fmul dword ptr ds:[unk_86b7e8]
fstp st(2)
fxch st(1)
fld st(0)
fadd st(0), st(2)
fstp dword ptr [esp + 4]
fsubp st(1), st(0)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [eax + 0Ch]
fsub dword ptr [esp + 010h]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 4]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
fstp dword ptr [eax - 4]
fld dword ptr [esp + 4]
add eax, 020h
dec ecx
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fstp dword ptr [eax - 0Ch]
jne near ptr loc_5cd870
lea eax, [edx + 040h]
mov ecx, 8
loc_5cd973:
fld dword ptr [eax - 040h]
fadd dword ptr [eax + 0A0h]
fld dword ptr [eax - 040h]
fsub dword ptr [eax + 0A0h]
fld dword ptr [eax + 080h]
fadd dword ptr [eax - 020h]
fld dword ptr [eax - 020h]
fsub dword ptr [eax + 080h]
fld dword ptr [eax + 060h]
fadd dword ptr [eax]
fld dword ptr [eax]
fsub dword ptr [eax + 060h]
fstp dword ptr [esp + 4]
fld dword ptr [eax + 020h]
fadd dword ptr [eax + 040h]
fld dword ptr [eax + 020h]
fsub dword ptr [eax + 040h]
fstp dword ptr [esp + 8]
fld st(0)
fadd st(0), st(6)
fxch st(6)
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fld st(1)
fadd st(0), st(4)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fadd st(0), st(6)
fstp dword ptr [eax - 040h]
fxch st(5)
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fstp dword ptr [eax + 040h]
fstp st(4)
fxch st(1)
fsubrp st(3), st(0)
fxch st(2)
fadd dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7e8]
fxch st(2)
fld dword ptr [esp + 010h]
fadd st(0), st(3)
fstp dword ptr [eax]
fld dword ptr [esp + 010h]
fsub st(0), st(3)
fstp dword ptr [eax + 080h]
fstp st(2)
fld dword ptr [esp + 8]
fadd dword ptr [esp + 4]
fld st(2)
fadd st(0), st(2)
fld st(1)
fsub st(0), st(1)
fmul dword ptr ds:[unk_86b7e4]
fxch st(2)
fmul dword ptr ds:[unk_86b7e0]
fadd st(0), st(2)
fstp dword ptr [esp + 010h]
fmul dword ptr ds:[unk_86b7dc]
fadd st(0), st(1)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fstp st(0)
fld dword ptr [esp + 4]
fadd st(0), st(2)
fmul dword ptr ds:[unk_86b7e8]
fstp st(2)
fxch st(1)
fld st(0)
fadd st(0), st(2)
fstp dword ptr [esp + 4]
fsubp st(1), st(0)
fld dword ptr [esp + 010h]
fadd st(0), st(1)
fstp dword ptr [eax + 060h]
fsub dword ptr [esp + 010h]
fstp dword ptr [eax + 020h]
fld dword ptr [esp + 4]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
fstp dword ptr [eax - 020h]
fld dword ptr [esp + 4]
add eax, 4
dec ecx
db 0D8h,064h,024h,00h ; fsub dword ptr [esp]
fstp dword ptr [eax + 09Ch]
jne near ptr loc_5cd973
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
