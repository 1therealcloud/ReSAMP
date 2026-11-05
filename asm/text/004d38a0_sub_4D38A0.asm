.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D38A0
.text segment byte public use32 'CODE'
_sub_4D38A0:
mov eax, ecx
mov byte ptr [eax], 0
mov word ptr [eax + 012h], 0
ret
db 090h,090h,090h,090h
.text ends
end
