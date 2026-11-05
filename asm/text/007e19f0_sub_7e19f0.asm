.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7e19f0
.text segment byte public use32 'CODE'
sub_7e19f0:
mov ecx, dword ptr [esp + 4]
xor eax, eax
xor edx, edx
mov al, byte ptr [ecx]
mov dl, byte ptr [ecx + 1]
shl eax, 8
add eax, edx
xor edx, edx
mov dl, byte ptr [ecx + 2]
shl eax, 8
add eax, edx
xor edx, edx
mov dl, byte ptr [ecx + 3]
shl eax, 8
add eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
