.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera16SetWideScreenOffEv
.text segment byte public use32 'CODE'
_ZN7CCamera16SetWideScreenOffEv:
cmp byte ptr [ecx + 03Dh], 1
sete al
mov byte ptr [ecx + 03Ch], al
ret
db 090h,090h,090h,090h,090h
.text ends
end
