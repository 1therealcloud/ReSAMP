.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6856F0
.text segment byte public use32 'CODE'
_sub_6856F0:
cmp word ptr [ecx + 02Ah], 0
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
