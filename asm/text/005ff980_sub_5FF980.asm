.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5FF980
.text segment byte public use32 'CODE'
_sub_5FF980:
mov eax, ecx
xor ecx, ecx
mov word ptr [eax + 0Ch], cx
mov word ptr [eax + 0Eh], cx
ret
db 090h,090h,090h
.text ends
end
