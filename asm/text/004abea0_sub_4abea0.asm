.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4abea0
public loc_4abeba
.text segment byte public use32 'CODE'
sub_4abea0:
fld dword ptr [ecx + 0BCh]
fcomp dword ptr [ecx + 0C0h]
fnstsw ax
test ah, 041h
jne short loc_4abeba
fld dword ptr [ecx + 0BCh]
ret
loc_4abeba:
fld dword ptr [ecx + 0C0h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
