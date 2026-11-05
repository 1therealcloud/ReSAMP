.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_588840
.text segment byte public use32 'CODE'
_sub_588840:
mov al, byte ptr [ecx + 0Eh]
test al, al
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
