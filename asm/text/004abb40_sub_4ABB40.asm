.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4ABB40
.text segment byte public use32 'CODE'
_sub_4ABB40:
fldlg2
fld dword ptr [esp + 4]
fyl2x
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
