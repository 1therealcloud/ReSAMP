.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public _ZN11CQuaternion3SetEfff
.text segment byte public use32 'CODE'
_ZN11CQuaternion3SetEfff:
sub esp, 0Ch
fld dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fcos
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fcos
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fld st(0)
fcos
fstp dword ptr [esp + 010h]
fxch st(4)
fsin
fstp dword ptr [esp + 018h]
fxch st(1)
fsin
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fxch st(2)
fsin
fstp dword ptr [esp + 014h]
fxch st(1)
fld st(0)
fmul st(0), st(2)
fstp dword ptr [esp + 4]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [esp + 018h]
fstp dword ptr [esp + 8]
fld dword ptr [esp + 018h]
fmul st(0), st(1)
fstp dword ptr [esp + 018h]
fstp st(0)
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [ecx + 0Ch]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 014h]
fld dword ptr [esp + 8]
fmul dword ptr [esp + 010h]
fsubp st(1), st(0)
fstp dword ptr [ecx]
fld dword ptr [esp + 014h]
fmul st(0), st(1)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 010h]
faddp st(1), st(0)
fstp dword ptr [ecx + 4]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 014h]
fsubp st(1), st(0)
fstp dword ptr [ecx + 8]
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
