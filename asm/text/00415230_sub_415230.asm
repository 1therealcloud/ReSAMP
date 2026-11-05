.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_415230
public loc_415257
public loc_415261
public loc_415280
public loc_41528d
public loc_4152ad
.text segment byte public use32 'CODE'
sub_415230:
mov edx, dword ptr [esp + 8]
fld dword ptr [edx + 0Ch]
mov ecx, dword ptr [esp + 4]
fld dword ptr [edx]
push esi
mov esi, dword ptr [esp + 010h]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jp short loc_415257
fld dword ptr [edx]
fsub st(0), st(1)
fstp dword ptr [ecx]
fld st(0)
fadd dword ptr [esi]
jmp short loc_415261
loc_415257:
fld dword ptr [esi]
fsub st(0), st(1)
fstp dword ptr [ecx]
fld st(0)
fadd dword ptr [edx]
loc_415261:
fstp dword ptr [ecx + 0Ch]
fld dword ptr [edx + 4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 5
jp short loc_415280
fld dword ptr [edx + 4]
fsub st(0), st(1)
fstp dword ptr [ecx + 4]
fld st(0)
fadd dword ptr [esi + 4]
jmp short loc_41528d
loc_415280:
fld dword ptr [esi + 4]
fsub st(0), st(1)
fstp dword ptr [ecx + 4]
fld st(0)
fadd dword ptr [edx + 4]
loc_41528d:
fstp dword ptr [ecx + 010h]
fld dword ptr [edx + 8]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_4152ad
fld dword ptr [edx + 8]
fsub st(0), st(1)
fstp dword ptr [ecx + 8]
fadd dword ptr [esi + 8]
pop esi
fstp dword ptr [ecx + 014h]
ret
loc_4152ad:
fld dword ptr [esi + 8]
pop esi
fsub st(0), st(1)
fstp dword ptr [ecx + 8]
fadd dword ptr [edx + 8]
fstp dword ptr [ecx + 014h]
ret
db 090h,090h,090h
.text ends
end
