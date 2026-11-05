.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIpow:near
extern _modf:near
extern fZero:byte
extern unk_858b1c:byte
extern unk_858c80:byte
extern unk_859ea8:byte
public sub_50a0a0
public loc_50a0d8
public loc_50a0de
.text segment byte public use32 'CODE'
sub_50a0a0:
sub esp, 8
mov eax, dword ptr [esp + 010h]
fld qword ptr ds:[unk_859ea8]
inc eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
call near ptr __CIpow
fmul dword ptr [esp + 0Ch]
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_50a0d8
fsub dword ptr ds:[unk_858c80]
jmp short loc_50a0de
loc_50a0d8:
fadd dword ptr ds:[unk_858c80]
loc_50a0de:
fmul dword ptr ds:[unk_858b1c]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
sub esp, 8
fstp qword ptr [esp]
call near ptr _modf
fstp st(0)
fld qword ptr [esp + 0Ch]
fst dword ptr [esp + 018h]
fld qword ptr ds:[unk_859ea8]
fild dword ptr [esp + 01Ch]
call near ptr __CIpow
fst dword ptr [esp + 018h]
fdivp st(1), st(0)
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
