.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C5E70
.text segment byte public use32 'CODE'
_sub_4C5E70:
mov edx, dword ptr [ecx]
lea eax, [edx + edx*4]
inc edx
lea eax, [ecx + eax*8 + 4]
mov dword ptr [ecx], edx
ret
db 090h,090h,090h
.text ends
end
