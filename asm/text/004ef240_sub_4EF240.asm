.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4EF240
.text segment byte public use32 'CODE'
_sub_4EF240:
mov al, byte ptr [ecx + 056h]
shr al, 6
and al, 1
movzx ax, al
ret
db 090h,090h,090h
.text ends
end
