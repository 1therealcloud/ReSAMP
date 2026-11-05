.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _BonesUsedSort
.text segment byte public use32 'CODE'
_BonesUsedSort:
mov ecx, dword ptr [esp + 4]
xor eax, eax
xor edx, edx
mov al, byte ptr [ecx]
mov ecx, dword ptr [esp + 8]
mov dl, byte ptr [ecx]
sub eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
