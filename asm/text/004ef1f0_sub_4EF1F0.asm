.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4EF1F0
.text segment byte public use32 'CODE'
_sub_4EF1F0:
mov al, byte ptr [ecx + 056h]
and al, 1
movzx ax, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
