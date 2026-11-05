.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ea290
.text segment byte public use32 'CODE'
sub_7ea290:
mov ecx, dword ptr [esp + 4]
xor eax, eax
cmp dword ptr [ecx], 1
sete al
ret
db 090h,090h,090h
.text ends
end
