.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B35E0
.text segment byte public use32 'CODE'
_sub_5B35E0:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx + 038h], al
mov byte ptr [ecx + 039h], dl
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
