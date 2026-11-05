.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858b8c:byte
public sub_411ec0
public loc_411f34
public loc_411f38
public loc_411f51
public loc_411f57
public loc_411f74
public loc_411f7a
public loc_411fe0
public loc_411ffb
public loc_41204d
public loc_412066
public loc_4120a1
.text segment byte public use32 'CODE'
sub_411ec0:
sub esp, 018h
mov ecx, dword ptr [esp + 01Ch]
fld dword ptr [ecx + 0Ch]
mov edx, dword ptr [esp + 020h]
fadd dword ptr [ecx]
fld dword ptr [ecx + 010h]
fadd dword ptr [ecx + 4]
fld dword ptr [ecx + 014h]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 8]
fxch st(1)
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [edx]
fsub dword ptr [esp + 0Ch]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [edx + 4]
fsub st(0), st(2)
fstp dword ptr [esp + 4]
fld dword ptr [edx + 8]
fsub st(0), st(1)
fstp dword ptr [esp + 8]
fstp st(0)
fstp st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_411f34
fld dword ptr [ecx + 0Ch]
fsub dword ptr [edx]
jmp short loc_411f38
loc_411f34:
fld dword ptr [edx]
fsub dword ptr [ecx]
loc_411f38:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_411f51
fld dword ptr [ecx + 010h]
fsub dword ptr [edx + 4]
jmp short loc_411f57
loc_411f51:
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
loc_411f57:
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_411f74
fld dword ptr [ecx + 014h]
fsub dword ptr [edx + 8]
jmp short loc_411f7a
loc_411f74:
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
loc_411f7a:
mov ecx, dword ptr [esp + 024h]
push esi
mov esi, dword ptr [edx]
fstp dword ptr [esp + 024h]
mov eax, ecx
fcom dword ptr [esp + 020h]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
fnstsw ax
pop esi
test ah, 5
jp short loc_411ffb
fcom dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_411ffb
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov dword ptr [esp + 8], 0
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 4], 0
db 0C7h,044h,024h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp], 0x3f800000
fnstsw ax
test ah, 041h
lea eax, [ecx + 010h]
je short loc_411fe0
db 0C7h,044h,024h,00h,00h,00h,080h,0BFh ; mov dword ptr [esp], 0xbf800000
loc_411fe0:
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fstp dword ptr [ecx + 028h]
mov dword ptr [eax], edx
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], edx
add esp, 018h
ret
loc_411ffb:
fld dword ptr [esp + 01Ch]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_412066
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jp short loc_412066
fld dword ptr ds:[fZero]
fld dword ptr [esp + 4]
mov dword ptr [esp + 4], 03F800000h
fcomp st(1)
fnstsw ax
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fstp dword ptr [esp + 8]
test ah, 041h
lea eax, [ecx + 010h]
mov dword ptr [eax], edx
je short loc_41204d
mov dword ptr [esp + 4], 0BF800000h
loc_41204d:
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 028h], eax
add esp, 018h
ret
loc_412066:
fld dword ptr ds:[fZero]
lea edx, [ecx + 010h]
fld dword ptr [esp + 8]
mov dword ptr [esp + 8], 03F800000h
fcomp st(1)
fnstsw ax
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
test ah, 041h
fstp dword ptr [esp + 4]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 4]
mov dword ptr [edx + 4], eax
je short loc_4120a1
mov dword ptr [esp + 8], 0BF800000h
loc_4120a1:
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 020h]
mov dword ptr [ecx + 028h], edx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
