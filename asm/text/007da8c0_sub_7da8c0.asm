.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7da8c0
.text segment byte public use32 'CODE'
sub_7da8c0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, eax
shr edx, 018h
mov byte ptr [ecx], dl
mov edx, eax
shr edx, 010h
mov byte ptr [ecx + 1], dl
mov edx, eax
shr edx, 8
mov byte ptr [ecx + 2], dl
mov byte ptr [ecx + 3], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
