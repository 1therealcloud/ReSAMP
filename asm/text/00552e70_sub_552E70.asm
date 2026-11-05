.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_552E70
public loc_552eac
.text segment byte public use32 'CODE'
_sub_552E70:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_552eac
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 5
jp short loc_552eac
fld dword ptr [esp + 8]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
jne short loc_552eac
fld dword ptr [esp + 8]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_552eac
mov al, 1
ret 8
loc_552eac:
xor al, al
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
