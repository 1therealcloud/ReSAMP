.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72A460
.text segment byte public use32 'CODE'
_sub_72A460:
xor eax, eax
cmp word ptr [esp + 4], 9
sete al
ret
db 090h,090h,090h,090h
.text ends
end
