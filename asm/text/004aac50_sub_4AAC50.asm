.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4AAC50
.text segment byte public use32 'CODE'
_sub_4AAC50:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 062h]
shl al, 2
xor al, dl
and al, 4
xor dl, al
mov byte ptr [ecx + 062h], dl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
