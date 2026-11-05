.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CCam22Using3rdPersonMouseCamEv:near
extern __ftol2:near
extern fZero:byte
extern unk_858628:byte
extern unk_858b40:byte
extern unk_858b8c:byte
extern unk_b6f19c:byte
extern unk_b7345c:byte
public _ZN4CPad19LookAroundLeftRightEv
public loc_540ea7
public loc_540eca
public loc_540ef3
public loc_540f07
public loc_540f2c
public loc_540f62
public loc_540f76
.text segment byte public use32 'CODE'
_ZN4CPad19LookAroundLeftRightEv:
push ecx
movsx eax, word ptr ds:[unk_b7345c]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp dword ptr ds:[fZero]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fnstsw ax
test ah, 5
jp short loc_540ea7
fchs
loc_540ea7:
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 041h
jne short loc_540f07
cmp word ptr [ecx + 010Eh], 0
jne short loc_540eca
cmp word ptr [ecx + 026h], 0
setne al
test al, al
jne short loc_540f07
loc_540eca:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_540ef3
fsub dword ptr ds:[unk_858628]
fadd dword ptr ds:[unk_858b40]
add esp, 4
jmp near ptr __ftol2
loc_540ef3:
fadd dword ptr ds:[unk_858628]
fsub dword ptr ds:[unk_858b40]
add esp, 4
jmp near ptr __ftol2
loc_540f07:
mov ecx, offset unk_b6f19c
call near ptr _ZN4CCam22Using3rdPersonMouseCamEv
test al, al
je short loc_540f76
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fnstsw ax
test ah, 5
jp short loc_540f2c
fchs
loc_540f2c:
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_540f76
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fnstsw ax
test ah, 041h
jne short loc_540f62
fsub dword ptr ds:[unk_858b40]
fmul dword ptr ds:[unk_858b8c]
add esp, 4
jmp near ptr __ftol2
loc_540f62:
fadd dword ptr ds:[unk_858b40]
fmul dword ptr ds:[unk_858b8c]
add esp, 4
jmp near ptr __ftol2
loc_540f76:
xor ax, ax
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
