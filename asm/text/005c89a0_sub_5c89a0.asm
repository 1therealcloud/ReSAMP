.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5c89a0
.text segment byte public use32 'CODE'
sub_5c89a0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 018h]
mov byte ptr [ecx + 024h], 1
ret
db 090h,090h,090h,090h
.text ends
end
