.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_661D80
.text segment byte public use32 'CODE'
_sub_661D80:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 054h]
shl al, 3
xor al, dl
and al, 8
xor dl, al
mov byte ptr [ecx + 054h], dl
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
