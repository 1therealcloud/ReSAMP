.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern fOne:byte
extern unk_858b8c:byte
extern unk_85f0ac:byte
public sub_6171f0
.text segment byte public use32 'CODE'
sub_6171f0:
sub esp, 010h
mov eax, dword ptr [esp + 014h]
fld dword ptr [eax]
fmul dword ptr ds:[_Pi]
fmul dword ptr ds:[unk_85f0ac]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [eax + 4]
fmul dword ptr ds:[_Pi]
fmul dword ptr ds:[unk_85f0ac]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [eax + 8]
fmul dword ptr ds:[_Pi]
fmul dword ptr ds:[unk_85f0ac]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
fld st(1)
fcos
fstp dword ptr [esp + 4]
fld st(0)
fcos
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 8]
fcos
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fxch st(1)
fsin
fstp dword ptr [esp + 0Ch]
fsin
fld dword ptr [esp + 8]
fsin
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 4]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 4]
fmul st(0), st(1)
fld dword ptr [esp + 0Ch]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fxch st(2)
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr [esp + 014h]
fmul st(0), st(2)
fld st(1)
fmul st(0), st(4)
fsubp st(1), st(0)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [esp + 8]
fmul st(0), st(3)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fmul dword ptr [esp + 014h]
fxch st(1)
fmul st(0), st(2)
fsubp st(1), st(0)
fld dword ptr [esp + 0Ch]
fmul st(0), st(2)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fst dword ptr [esp + 8]
fmul dword ptr [esp + 8]
mov eax, dword ptr [esp + 018h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr ds:[fOne]
fdiv st(0), st(1)
fstp dword ptr [esp + 014h]
fstp st(0)
fld dword ptr [esp + 014h]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fstp dword ptr [eax]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fstp dword ptr [eax + 8]
fstp st(0)
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 8]
fstp dword ptr [eax + 0Ch]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
