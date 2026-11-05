.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B3550
.text segment byte public use32 'CODE'
_sub_5B3550:
mov ax, word ptr [esp + 8]
mov edx, dword ptr [esp + 4]
mov word ptr [ecx + edx*2 + 02D6h], ax
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
