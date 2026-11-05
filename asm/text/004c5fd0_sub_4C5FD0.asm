.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C5FD0
.text segment byte public use32 'CODE'
_sub_4C5FD0:
mov edx, dword ptr [ecx]
mov eax, edx
imul eax, eax, 044h
inc edx
lea eax, [eax + ecx*1 + 4]
mov dword ptr [ecx], edx
ret
db 090h
.text ends
end
