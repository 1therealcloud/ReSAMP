.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411C00
.text segment byte public use32 'CODE'
_sub_411C00:
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 021h], al
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
