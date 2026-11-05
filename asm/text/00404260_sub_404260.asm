.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_404260
.text segment byte public use32 'CODE'
_sub_404260:
fld dword ptr [ecx]
fsub dword ptr [esp + 4]
fstp dword ptr [ecx]
fld dword ptr [esp + 4]
fadd dword ptr [ecx + 8]
fstp dword ptr [ecx + 8]
fld dword ptr [ecx + 0Ch]
fsub dword ptr [esp + 8]
fstp dword ptr [ecx + 0Ch]
fld dword ptr [esp + 8]
fadd dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
