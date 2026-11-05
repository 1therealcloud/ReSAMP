.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41BD60
.text segment byte public use32 'CODE'
_sub_41BD60:
mov dl, byte ptr [ecx + 036h]
mov al, byte ptr [esp + 4]
shl al, 3
and dl, 7
or al, dl
mov byte ptr [ecx + 036h], al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
