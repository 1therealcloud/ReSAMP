.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern g_blendDist_:byte
extern unk_872728:byte
extern unk_872944:byte
extern unk_b6f9ac:byte
extern unk_b6f9b0:byte
extern unk_b6f9b4:byte
public _ZN6CGlass19CalcAlphaWithNormalEP7CVector
.text segment byte public use32 'CODE'
_ZN6CGlass19CalcAlphaWithNormalEP7CVector:
sub esp, 018h
mov eax, dword ptr ds:[unk_b6f9ac]
mov ecx, dword ptr ds:[unk_b6f9b0]
mov edx, dword ptr ds:[unk_b6f9b4]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 4], ecx
fld dword ptr [esp + 4]
fmul dword ptr [eax + 4]
mov dword ptr [esp + 8], edx
fld dword ptr [esp + 8]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul dword ptr [eax]
faddp st(1), st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fld st(0)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
fxch st(1)
fmul dword ptr [eax + 8]
fstp dword ptr [esp + 014h]
db 0D8h,06Ch,024h,00h ; fsubr dword ptr [esp]
fld dword ptr [esp + 4]
fsub dword ptr [esp + 010h]
fld dword ptr [esp + 8]
fsub dword ptr [esp + 014h]
fxch st(1)
faddp st(2), st(0)
fxch st(1)
fmul dword ptr ds:[unk_872728]
fld st(1)
fmul dword ptr ds:[unk_872728]
fsubp st(1), st(0)
fxch st(1)
fstp st(0)
fld st(0)
fmul st(0), st(1)
fmul st(0), st(1)
fmul st(0), st(1)
fmul st(0), st(1)
fmul st(0), st(1)
fmul dword ptr ds:[unk_872944]
fadd dword ptr ds:[g_blendDist_]
call near ptr __ftol2
fstp st(0)
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
