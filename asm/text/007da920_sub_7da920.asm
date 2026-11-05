.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7da920
.text segment byte public use32 'CODE'
sub_7da920:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, eax
shr edx, 8
mov byte ptr [ecx], dl
mov byte ptr [ecx + 1], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
