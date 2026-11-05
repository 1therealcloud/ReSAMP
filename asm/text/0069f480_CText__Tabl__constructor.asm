.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _CText__Tabl__constructor
.text segment byte public use32 'CODE'
_CText__Tabl__constructor:
mov eax, ecx
mov word ptr [eax + 0960h], 0
ret
db 090h,090h,090h,090h
.text ends
end
