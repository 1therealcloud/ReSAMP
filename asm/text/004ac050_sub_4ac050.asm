.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIpow:near
extern fZero:byte
extern unk_85862c:byte
extern unk_858b1c:byte
extern unk_859ea8:byte
public sub_4ac050
public loc_4ac068
public loc_4ac07e
.text segment byte public use32 'CODE'
sub_4ac050:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4ac068
fld dword ptr ds:[fZero]
ret
loc_4ac068:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4ac07e
fld dword ptr [esp + 8]
ret
loc_4ac07e:
fld qword ptr ds:[unk_859ea8]
fld dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b1c]
call near ptr __CIpow
fstp dword ptr [esp + 4]
fld qword ptr ds:[unk_859ea8]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b1c]
call near ptr __CIpow
fadd dword ptr [esp + 4]
fdiv dword ptr [esp + 4]
fldlg2
fxch st(1)
fyl2x
fmul dword ptr ds:[unk_85862c]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
