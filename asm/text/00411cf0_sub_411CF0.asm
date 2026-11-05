.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411CF0
.text segment byte public use32 'CODE'
_sub_411CF0:
mov ax, word ptr [esp + 4]
mov word ptr [ecx + 0Ch], ax
mov byte ptr [ecx], 3
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
