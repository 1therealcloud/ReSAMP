.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CBox6RecalcEv
public loc_40ee36
public loc_40ee4f
public loc_40ee68
.text segment byte public use32 'CODE'
_ZN4CBox6RecalcEv:
fld dword ptr [ecx]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_40ee36
fld dword ptr [ecx]
mov eax, dword ptr [ecx + 0Ch]
fstp dword ptr [ecx + 0Ch]
mov dword ptr [ecx], eax
loc_40ee36:
fld dword ptr [ecx + 4]
fcomp dword ptr [ecx + 010h]
fnstsw ax
test ah, 041h
jne short loc_40ee4f
fld dword ptr [ecx + 4]
mov edx, dword ptr [ecx + 010h]
fstp dword ptr [ecx + 010h]
mov dword ptr [ecx + 4], edx
loc_40ee4f:
fld dword ptr [ecx + 8]
fcomp dword ptr [ecx + 014h]
fnstsw ax
test ah, 041h
jne short loc_40ee68
fld dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 014h]
fstp dword ptr [ecx + 014h]
mov dword ptr [ecx + 8], eax
loc_40ee68:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
