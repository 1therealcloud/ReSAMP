.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_558E30
.text segment byte public use32 'CODE'
_sub_558E30:
cmp word ptr [esp + 4], 052h
setb al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
