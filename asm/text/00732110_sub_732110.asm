.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_732110
public loc_73212b
.text segment byte public use32 'CODE'
_sub_732110:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 8]
mov ecx, dword ptr [esp + 8]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 1
jne short loc_73212b
mov eax, 1
ret
loc_73212b:
xor eax, eax
ret
db 090h,090h
.text ends
end
