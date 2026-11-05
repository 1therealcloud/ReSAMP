.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CCollisionPlugin__getSize
.text segment byte public use32 'CODE'
CCollisionPlugin__getSize:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
