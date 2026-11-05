.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_541f70
.text segment byte public use32 'CODE'
sub_541f70:
mov al, byte ptr [ecx + 036h]
and al, 0F8h
neg al
sbb al, al
inc al
ret
db 090h,090h,090h,090h
.text ends
end
