.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4070B0
.text segment byte public use32 'CODE'
_sub_4070B0:
mov dl, byte ptr [ecx + 6]
mov al, byte ptr [esp + 4]
or dl, al
mov byte ptr [ecx + 6], dl
ret 4
db 090h
.text ends
end
