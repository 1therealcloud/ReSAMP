.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4dc670
public loc_4dc6a3
.text segment byte public use32 'CODE'
sub_4dc670:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_4dc6a3
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 044h
jp short loc_4dc6a3
fld dword ptr [ecx + 8]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 044h
jp short loc_4dc6a3
mov eax, 1
ret
loc_4dc6a3:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
