.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6B6790
.text segment byte public use32 'CODE'
_sub_6B6790:
mov al, byte ptr [ecx + 0805h]
test al, al
sete al
ret
db 090h,090h,090h,090h
.text ends
end
