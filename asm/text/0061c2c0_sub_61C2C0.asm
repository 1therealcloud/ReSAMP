.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_61C2C0
.text segment byte public use32 'CODE'
_sub_61C2C0:
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 033h], al
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
