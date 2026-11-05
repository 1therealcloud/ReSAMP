.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_412850
public loc_4128d8
public loc_412925
public loc_412964
.text segment byte public use32 'CODE'
sub_412850:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 018h]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fld dword ptr [edx]
fsub dword ptr [eax]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr [edx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 4]
fld dword ptr [edx + 8]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 8]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fmul st(0), st(3)
fld dword ptr [esp + 8]
fmul st(0), st(2)
faddp st(1), st(0)
fld dword ptr [esp + 4]
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_4128d8
fstp st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
add esp, 0Ch
ret
loc_4128d8:
fld st(2)
fmulp st(3), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(3), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(3), st(0)
fstp st(0)
fstp st(0)
fld dword ptr [esp + 014h]
fcomp st(1)
fnstsw ax
test ah, 1
jne short loc_412925
fstp st(0)
fld dword ptr [edx]
fsub dword ptr [ecx]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
add esp, 0Ch
ret
loc_412925:
fld dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 4]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
db 0D8h,04Ch,024h,00h ; fmul dword ptr [esp]
faddp st(1), st(0)
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 014h]
fdiv st(0), st(2)
fsubp st(1), st(0)
fstp st(1)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_412964
fstp st(0)
fld dword ptr ds:[fZero]
loc_412964:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
