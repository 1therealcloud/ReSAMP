.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_463450
.text segment byte public use32 'CODE'
_sub_463450:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [edx]
mov eax, dword ptr [ecx]
add ecx, 4
mov dword ptr [edx], ecx
ret
db 090h,090h
.text ends
end
