.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4ABC20
.text segment byte public use32 'CODE'
_sub_4ABC20:
fld dword ptr [ecx + 0540h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
