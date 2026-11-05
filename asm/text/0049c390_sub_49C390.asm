.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_49C390
.text segment byte public use32 'CODE'
_sub_49C390:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
sub edx, eax
mov eax, 078787879h
imul edx
mov eax, edx
sar eax, 5
mov ecx, eax
shr ecx, 01Fh
add eax, ecx
ret 4
db 090h,090h
.text ends
end
