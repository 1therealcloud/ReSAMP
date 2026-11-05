.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4383B0
.text segment byte public use32 'CODE'
_sub_4383B0:
fld dword ptr [esp + 4]
fadd dword ptr [ecx + 030h]
fstp dword ptr [ecx + 030h]
fld dword ptr [esp + 8]
fadd dword ptr [ecx + 034h]
fstp dword ptr [ecx + 034h]
fld dword ptr [esp + 0Ch]
fadd dword ptr [ecx + 038h]
fstp dword ptr [ecx + 038h]
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
