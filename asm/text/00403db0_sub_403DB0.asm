.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_403DB0
.text segment byte public use32 'CODE'
_sub_403DB0:
mov al, byte ptr [ecx + 036h]
and al, 0F9h
or al, 1
mov byte ptr [ecx + 036h], al
ret
db 090h,090h,090h,090h,090h
.text ends
end
