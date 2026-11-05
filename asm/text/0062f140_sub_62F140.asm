.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_62F140
.text segment byte public use32 'CODE'
_sub_62F140:
mov al, byte ptr [esp + 4]
mov dl, byte ptr [esp + 8]
mov byte ptr [ecx + 0Ch], al
mov al, byte ptr [esp + 0Ch]
mov byte ptr [ecx + 0Dh], dl
mov byte ptr [ecx + 0Eh], al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
