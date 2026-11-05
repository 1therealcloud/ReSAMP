.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D37D0
.text segment byte public use32 'CODE'
_sub_4D37D0:
fld dword ptr [ecx]
fchs
fstp dword ptr [ecx]
fld dword ptr [ecx + 4]
fchs
fstp dword ptr [ecx + 4]
fld dword ptr [ecx + 8]
fchs
fstp dword ptr [ecx + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
