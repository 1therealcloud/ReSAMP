.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwSListGetEntry
.text segment byte public use32 'CODE'
__rwSListGetEntry:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [ecx]
imul eax, dword ptr [esp + 8]
add eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
