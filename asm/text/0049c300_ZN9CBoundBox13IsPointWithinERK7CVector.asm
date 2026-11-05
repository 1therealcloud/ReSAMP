.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CBoundBox13IsPointWithinERK7CVector
public loc_49c354
.text segment byte public use32 'CODE'
_ZN9CBoundBox13IsPointWithinERK7CVector:
mov edx, dword ptr [esp + 4]
fld dword ptr [edx]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 1
jne short loc_49c354
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 1
jne short loc_49c354
fld dword ptr [edx + 8]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 1
jne short loc_49c354
fld dword ptr [edx]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
jp short loc_49c354
fld dword ptr [edx + 4]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
jp short loc_49c354
fld dword ptr [edx + 8]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 041h
jp short loc_49c354
mov al, 1
ret 4
loc_49c354:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
