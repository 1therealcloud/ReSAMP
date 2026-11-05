.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CPlaceable__GetRotation
public loc_441dc2
.text segment byte public use32 'CODE'
CPlaceable__GetRotation:
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_441dc2
fld dword ptr [eax + 010h]
fchs
fld dword ptr [eax + 014h]
fpatan
ret
loc_441dc2:
fld dword ptr [ecx + 010h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
