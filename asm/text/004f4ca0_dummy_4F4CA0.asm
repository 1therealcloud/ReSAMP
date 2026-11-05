.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_4F4CA0
.text segment byte public use32 'CODE'
dummy_4F4CA0:
mov al, byte ptr [ecx + 0428h]
shr al, 5
and al, 1
ret
db 090h,090h,090h,090h
.text ends
end
