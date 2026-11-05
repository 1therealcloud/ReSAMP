.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_667530
public loc_667562
public loc_667577
.text segment byte public use32 'CODE'
_sub_667530:
mov al, byte ptr [esp + 010h]
test al, al
jne short loc_667562
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 044h
jp short loc_667562
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 044h
jp short loc_667562
fld dword ptr [ecx + 010h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 044h
jnp short loc_667577
loc_667562:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], eax
loc_667577:
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
