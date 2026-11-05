.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_404190
public loc_4041ac
.text segment byte public use32 'CODE'
_sub_404190:
fld dword ptr [ecx]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
je short loc_4041ac
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [ecx + 4]
fnstsw ax
test ah, 041h
je short loc_4041ac
xor eax, eax
ret
loc_4041ac:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
