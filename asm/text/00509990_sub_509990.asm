.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_509990
.text segment byte public use32 'CODE'
_sub_509990:
mov al, byte ptr [ecx + 012Ch]
xor al, byte ptr [esp + 4]
mov dl, byte ptr [ecx + 012Ch]
and al, 1
xor dl, al
mov byte ptr [ecx + 012Ch], dl
ret 4
db 090h,090h,090h
.text ends
end
