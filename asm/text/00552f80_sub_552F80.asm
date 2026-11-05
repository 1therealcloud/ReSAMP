.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_552F80
public loc_552fd8
.text segment byte public use32 'CODE'
_sub_552F80:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
jne short loc_552fd8
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_552fd8
fld dword ptr [esp + 8]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
jne short loc_552fd8
fld dword ptr [esp + 8]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 5
jp short loc_552fd8
fld dword ptr [esp + 0Ch]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
jne short loc_552fd8
fld dword ptr [esp + 0Ch]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 5
jp short loc_552fd8
mov al, 1
ret 0Ch
loc_552fd8:
xor al, al
ret 0Ch
db 090h,090h,090h
.text ends
end
