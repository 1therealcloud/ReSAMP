.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4DAAA0
.text segment byte public use32 'CODE'
_sub_4DAAA0:
movzx eax, byte ptr [esp + 4]
mov dx, word ptr [esp + 8]
mov word ptr [ecx + eax*2 + 07Ch], dx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
