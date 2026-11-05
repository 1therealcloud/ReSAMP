.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c0ecc0:byte
public _sub_5B9FB0
.text segment byte public use32 'CODE'
_sub_5B9FB0:
mov ax, word ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov word ptr [ecx*2 + unk_c0ecc0], ax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
