.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_858c14:byte
extern unk_8594f0:byte
public sub_43c880
public loc_43c8a2
.text segment byte public use32 'CODE'
sub_43c880:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858c14]
fnstsw ax
test ah, 5
jp short loc_43c8a2
mov eax, dword ptr [esp + 010h]
fld dword ptr ds:[fZero]
mov dword ptr [eax], 03F000000h
ret
loc_43c8a2:
fld dword ptr [esp + 4]
mov ecx, dword ptr [esp + 010h]
fdiv dword ptr [esp + 8]
fld dword ptr ds:[_Pi]
fmul st(0), st(1)
fcos
fmul dword ptr ds:[unk_858b8c]
fsubr dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx]
fmul dword ptr ds:[_twoPi]
fsin
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_8594f0]
fmulp st(1), st(0)
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 0Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858b8c]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
ret
db 090h,090h,090h
.text ends
end
