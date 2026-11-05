.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C5CF0
.text segment byte public use32 'CODE'
_sub_4C5CF0:
mov edx, dword ptr [ecx]
mov eax, edx
shl eax, 5
inc edx
lea eax, [eax + ecx*1 + 4]
mov dword ptr [ecx], edx
ret
db 090h
.text ends
end
