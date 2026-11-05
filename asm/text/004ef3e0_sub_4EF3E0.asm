.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _sub_4EF3E0
public loc_4ef3f6
.text segment byte public use32 'CODE'
_sub_4EF3E0:
fld dword ptr [ecx + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4ef3f6
mov eax, dword ptr [ecx + 01Ch]
mov dword ptr [ecx + 064h], eax
loc_4ef3f6:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
