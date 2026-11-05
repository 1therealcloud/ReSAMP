.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5FE8C0
.text segment byte public use32 'CODE'
_sub_5FE8C0:
mov al, byte ptr [ecx + 8]
test al, al
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
