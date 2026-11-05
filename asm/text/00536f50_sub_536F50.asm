.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_536F50
.text segment byte public use32 'CODE'
_sub_536F50:
mov ax, word ptr [esp + 4]
mov dx, word ptr [esp + 8]
mov word ptr [ecx], ax
mov ax, word ptr [esp + 0Ch]
mov word ptr [ecx + 2], dx
mov dl, byte ptr [esp + 010h]
mov word ptr [ecx + 4], ax
mov al, byte ptr [esp + 014h]
mov byte ptr [ecx + 6], dl
mov byte ptr [ecx + 7], al
ret 014h
db 090h,090h,090h,090h,090h
.text ends
end
