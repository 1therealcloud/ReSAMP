.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation11ms_nNumGangE:byte
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern unk_858b14:byte
extern unk_85b320:byte
extern unk_96915b:byte
extern unk_c0bc48:byte
extern unk_c0ec40:byte
extern unk_c0ec44:byte
extern unk_c0ec48:byte
extern unk_c0ec4c:byte
extern unk_c0ec50:byte
extern unk_c0ec54:byte
extern unk_c0ec58:byte
extern unk_c0ec5c:byte
extern unk_c0ec60:byte
public _ZN9CPopCycle25PickGangToCreateMembersOfEv
public loc_60f90c
public loc_60f9a0
public loc_60f9f8
public loc_60fa2c
public loc_60fa60
public loc_60fa94
public loc_60fac8
public loc_60fafc
public loc_60fb30
public loc_60fb64
public loc_60fb98
public loc_60fbc4
.text segment byte public use32 'CODE'
_ZN9CPopCycle25PickGangToCreateMembersOfEv:
mov al, byte ptr ds:[unk_96915b]
sub esp, 0Ch
test al, al
je short loc_60f90c
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_85b320]
call near ptr __ftol2
mov ecx, 7
sub ecx, eax
mov eax, ecx
add esp, 0Ch
ret
loc_60f90c:
mov ecx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
movzx edx, byte ptr [ecx]
movzx eax, byte ptr [ecx + 1]
mov dword ptr [esp + 8], edx
movzx edx, byte ptr [ecx + 2]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], eax
movzx eax, byte ptr [ecx + 3]
fiadd dword ptr [esp + 8]
mov dword ptr [esp + 8], edx
fiadd dword ptr [esp + 8]
movzx edx, byte ptr [ecx + 4]
mov dword ptr [esp + 8], eax
fiadd dword ptr [esp + 8]
movzx eax, byte ptr [ecx + 5]
mov dword ptr [esp + 8], edx
fiadd dword ptr [esp + 8]
movzx edx, byte ptr [ecx + 6]
mov dword ptr [esp + 8], eax
fiadd dword ptr [esp + 8]
movzx eax, byte ptr [ecx + 7]
mov dword ptr [esp + 8], edx
fiadd dword ptr [esp + 8]
movzx edx, byte ptr [ecx + 8]
mov dword ptr [esp + 8], eax
fiadd dword ptr [esp + 8]
movzx eax, byte ptr [ecx + 9]
mov dword ptr [esp + 8], edx
fiadd dword ptr [esp + 8]
mov dword ptr [esp + 8], eax
fiadd dword ptr [esp + 8]
fst dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_60f9a0
xor eax, eax
add esp, 0Ch
ret
loc_60f9a0:
fld dword ptr ds:[fZero]
movzx eax, byte ptr [ecx]
fld dword ptr ds:[fOne]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
fdiv dword ptr [esp + 8]
xor edx, edx
fstp dword ptr [esp + 4]
fld dword ptr ds:[fOne]
fdiv dword ptr ds:[unk_c0bc48]
fstp dword ptr [esp + 8]
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[_ZN11CPopulation11ms_nNumGangE]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60f9f8
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60f9f8:
movzx eax, byte ptr [ecx + 1]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec40]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60fa2c
fstp st(0)
mov edx, 1
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60fa2c:
movzx eax, byte ptr [ecx + 2]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec44]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60fa60
fstp st(0)
mov edx, 2
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60fa60:
movzx eax, byte ptr [ecx + 3]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec48]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60fa94
fstp st(0)
mov edx, 3
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60fa94:
movzx eax, byte ptr [ecx + 4]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec4c]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60fac8
fstp st(0)
mov edx, 4
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60fac8:
movzx eax, byte ptr [ecx + 5]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec50]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60fafc
fstp st(0)
mov edx, 5
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60fafc:
movzx eax, byte ptr [ecx + 6]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec54]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60fb30
fstp st(0)
mov edx, 6
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60fb30:
movzx eax, byte ptr [ecx + 7]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec58]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60fb64
fstp st(0)
mov edx, 7
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60fb64:
movzx eax, byte ptr [ecx + 8]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec5c]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_60fb98
fstp st(0)
mov edx, 8
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
loc_60fb98:
movzx ecx, byte ptr [ecx + 9]
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fmul dword ptr [esp + 4]
fild dword ptr ds:[unk_c0ec60]
fmul dword ptr [esp + 8]
fsubp st(1), st(0)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne short loc_60fbc4
mov edx, 9
loc_60fbc4:
lea eax, [edx + 7]
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
