.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c20:byte
extern unk_858cb0:byte
extern unk_858cc4:byte
public sub_427fe0
public loc_42801b
public loc_428038
.text segment byte public use32 'CODE'
sub_427fe0:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 04Ch]
fld dword ptr [eax + 048h]
fld dword ptr [eax + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[unk_858cb0]
fnstsw ax
test ah, 041h
jne short loc_42801b
fstp st(0)
fld dword ptr ds:[unk_858cc4]
ret
loc_42801b:
fsubr dword ptr ds:[unk_858c20]
fld dword ptr ds:[unk_858cb0]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_428038
fstp st(0)
fld dword ptr ds:[unk_858cb0]
loc_428038:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
