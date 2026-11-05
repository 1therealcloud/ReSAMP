.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern unk_c8047c:byte
extern unk_c80480:byte
extern unk_c80498:byte
extern unk_c8049c:byte
extern unk_c804b4:byte
extern unk_c804b8:byte
extern unk_c804d0:byte
extern unk_c804d4:byte
public _ZN9CSprite2d34OffsetTexCoordForBilinearFilteringEff
.text segment byte public use32 'CODE'
_ZN9CSprite2d34OffsetTexCoordForBilinearFilteringEff:
fld dword ptr [esp + 4]
db 0DCh,0C0h ; fadd st(0), st(0)
fdivr dword ptr ds:[fOne]
fld dword ptr ds:[unk_c8047c]
fadd st(0), st(1)
fstp dword ptr ds:[unk_c8047c]
fld dword ptr [esp + 8]
db 0DCh,0C0h ; fadd st(0), st(0)
fdivr dword ptr ds:[fOne]
fld dword ptr ds:[unk_c80480]
fadd st(0), st(1)
fstp dword ptr ds:[unk_c80480]
fld st(1)
fadd dword ptr ds:[unk_c80498]
fstp dword ptr ds:[unk_c80498]
fld dword ptr ds:[unk_c8049c]
fadd st(0), st(1)
fstp dword ptr ds:[unk_c8049c]
fld st(1)
fadd dword ptr ds:[unk_c804b4]
fstp dword ptr ds:[unk_c804b4]
fld dword ptr ds:[unk_c804b8]
fadd st(0), st(1)
fstp dword ptr ds:[unk_c804b8]
fxch st(1)
fadd dword ptr ds:[unk_c804d0]
fstp dword ptr ds:[unk_c804d0]
fadd dword ptr ds:[unk_c804d4]
fstp dword ptr ds:[unk_c804d4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
