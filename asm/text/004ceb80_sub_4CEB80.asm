.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4CEB80
.text segment byte public use32 'CODE'
_sub_4CEB80:
fld dword ptr [esp + 4]
fsub dword ptr [ecx + 018h]
fmul dword ptr [esp + 8]
fstp dword ptr [ecx + 01Ch]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
