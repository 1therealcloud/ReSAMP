.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B3430
.text segment byte public use32 'CODE'
_sub_5B3430:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx], al
mov byte ptr [ecx + 1], dl
ret 8
.text ends
end
