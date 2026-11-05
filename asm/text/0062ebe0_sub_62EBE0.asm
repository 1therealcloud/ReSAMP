.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_62EBE0
.text segment byte public use32 'CODE'
_sub_62EBE0:
mov eax, dword ptr [ecx + 0480h]
add dword ptr [eax + 080h], 5
ret
db 090h,090h
.text ends
end
