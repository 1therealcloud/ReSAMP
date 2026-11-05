.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4070C0
.text segment byte public use32 'CODE'
_sub_4070C0:
xor eax, eax
mov al, byte ptr [ecx + 6]
and eax, dword ptr [esp + 4]
ret 4
db 090h,090h,090h,090h
.text ends
end
