.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
public _sub_6096F0
.text segment byte public use32 'CODE'
_sub_6096F0:
fld dword ptr ds:[fMinusOne]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
