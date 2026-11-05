.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_532530
.text segment byte public use32 'CODE'
_sub_532530:
mov al, byte ptr [ecx + 036h]
and al, 0FDh
or al, 5
mov byte ptr [ecx + 036h], al
ret
db 090h,090h,090h,090h,090h
.text ends
end
