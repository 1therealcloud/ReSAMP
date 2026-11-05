.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_668250
public loc_668260
public loc_668263
public loc_66829d
public loc_6682ba
.text segment byte public use32 'CODE'
sub_668250:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_668260
add eax, 030h
jmp short loc_668263
loc_668260:
lea eax, [ecx + 4]
loc_668263:
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax]
fsub dword ptr [ecx + 0Ch]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 010h]
fld st(1)
fmulp st(2), st(0)
fld st(0)
fmul st(0), st(1)
faddp st(2), st(0)
fstp st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 0Ch]
fld st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_66829d
fstp st(0)
mov dword ptr [ecx + 8], 4
ret 010h
loc_66829d:
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_6682ba
mov dword ptr [ecx + 8], 6
ret 010h
loc_6682ba:
mov dword ptr [ecx + 8], 7
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
