.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4AB310
.text segment byte public use32 'CODE'
_sub_4AB310:
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 8], al
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
