.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_509760
public loc_50979c
.text segment byte public use32 'CODE'
sub_509760:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_50979c
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 044h
jp short loc_50979c
fld dword ptr [ecx + 8]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 044h
jp short loc_50979c
mov eax, 1
xor ecx, ecx
test al, al
sete cl
mov al, cl
ret
loc_50979c:
xor eax, eax
xor ecx, ecx
test al, al
sete cl
mov al, cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
