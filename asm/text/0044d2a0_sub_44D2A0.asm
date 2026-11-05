.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public _sub_44D2A0
.text segment byte public use32 'CODE'
_sub_44D2A0:
fld dword ptr ds:[fZero]
ret 010h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
