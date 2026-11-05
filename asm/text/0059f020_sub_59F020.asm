.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_59F020
.text segment byte public use32 'CODE'
_sub_59F020:
mov al, byte ptr [ecx + 036h]
and al, 0FCh
or al, 4
mov byte ptr [ecx + 036h], al
ret
db 090h,090h,090h,090h,090h
.text ends
end
