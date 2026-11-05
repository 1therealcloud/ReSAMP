.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c88958:byte
extern unk_c89118:byte
public _ZN10CExplosion25RemoveAllExplosionsInAreaE7CVectorf
public loc_7369e7
public loc_736a2a
.text segment byte public use32 'CODE'
_ZN10CExplosion25RemoveAllExplosionsInAreaE7CVectorf:
mov ecx, offset unk_c88958
xor dl, dl
loc_7369e7:
cmp byte ptr [ecx + 020h], dl
je short loc_736a2a
fld dword ptr [esp + 0Ch]
fsub dword ptr [ecx + 4]
fld dword ptr [esp + 8]
fsub dword ptr [ecx]
fld dword ptr [esp + 4]
fsub dword ptr [ecx - 4]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_736a2a
mov byte ptr [ecx + 020h], dl
loc_736a2a:
add ecx, 07Ch
cmp ecx, offset unk_c89118
jl short loc_7369e7
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
