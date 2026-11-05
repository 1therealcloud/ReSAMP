.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_463480
.text segment byte public use32 'CODE'
_sub_463480:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [edx]
mov al, byte ptr [ecx]
inc ecx
mov dword ptr [edx], ecx
ret
db 090h,090h,090h,090h
.text ends
end
