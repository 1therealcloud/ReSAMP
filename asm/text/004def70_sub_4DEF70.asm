.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4DEF70
.text segment byte public use32 'CODE'
_sub_4DEF70:
mov al, byte ptr [ecx + 036h]
xor al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 036h]
and al, 7
xor dl, al
mov byte ptr [ecx + 036h], dl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
