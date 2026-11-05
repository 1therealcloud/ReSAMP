.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4156d0
public loc_415709
public loc_41570b
public loc_415724
.text segment byte public use32 'CODE'
sub_4156d0:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
fld dword ptr [eax]
fabs
fld dword ptr [eax + 4]
fabs
fstp dword ptr [esp + 4]
fld dword ptr [eax + 8]
fabs
fstp dword ptr [esp + 8]
fcom dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_415709
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
jne short loc_41570b
xor eax, eax
add esp, 0Ch
ret
loc_415709:
fstp st(0)
loc_41570b:
fld dword ptr [esp + 4]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 041h
mov eax, 2
je short loc_415724
mov eax, 4
loc_415724:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
