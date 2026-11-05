.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4CF9B0
.text segment byte public use32 'CODE'
_sub_4CF9B0:
fld dword ptr [esp + 4]
fmul dword ptr [ecx]
fstp dword ptr [ecx]
fld dword ptr [esp + 4]
fmul dword ptr [ecx + 4]
fstp dword ptr [ecx + 4]
fld dword ptr [esp + 4]
fmul dword ptr [ecx + 8]
fstp dword ptr [ecx + 8]
fld dword ptr [esp + 4]
fmul dword ptr [ecx + 0Ch]
fstp dword ptr [ecx + 0Ch]
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
