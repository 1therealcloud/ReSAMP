.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859520:byte
extern unk_859524:byte
extern unk_ba67ac:byte
extern unk_ba67b0:byte
extern unk_ba67b4:byte
extern unk_ba67c0:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN6CRadar10LimitToMapEPfS0_
public loc_583361
public loc_58336c
public loc_58339e
public loc_5833a0
public loc_5833c3
public loc_5833c5
public loc_5833ec
public loc_5833ee
public loc_583411
.text segment byte public use32 'CODE'
_ZN6CRadar10LimitToMapEPfS0_:
push ecx
mov al, byte ptr ds:[unk_ba67c0]
test al, al
jne short loc_583361
mov eax, 08Ch
jmp short loc_58336c
loc_583361:
fld dword ptr ds:[unk_ba67ac]
call near ptr __ftol2
loc_58336c:
mov ecx, dword ptr [esp + 8]
movsx eax, ax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fld dword ptr ds:[unk_ba67b0]
fsub st(0), st(1)
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmulp st(1), st(0)
fcom dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_58339e
fstp dword ptr [ecx]
jmp short loc_5833a0
loc_58339e:
fstp st(0)
loc_5833a0:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fld st(1)
fadd dword ptr ds:[unk_ba67b0]
fmulp st(1), st(0)
fcom dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_5833c3
fstp dword ptr [ecx]
jmp short loc_5833c5
loc_5833c3:
fstp st(0)
loc_5833c5:
fild dword ptr ds:[unk_c17048]
mov ecx, dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_ba67b4]
fsub st(0), st(2)
fmulp st(1), st(0)
fcom dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_5833ec
fstp dword ptr [ecx]
jmp short loc_5833ee
loc_5833ec:
fstp st(0)
loc_5833ee:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fxch st(1)
fadd dword ptr ds:[unk_ba67b4]
fmulp st(1), st(0)
fcom dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_583411
fstp dword ptr [ecx]
pop ecx
ret
loc_583411:
fstp st(0)
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
