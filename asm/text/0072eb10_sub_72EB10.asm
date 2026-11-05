.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72EB10
.text segment byte public use32 'CODE'
_sub_72EB10:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [edx]
mov edx, dword ptr [ecx + 040h]
mov eax, 0FFFFFFF0h
sub eax, esi
add edx, eax
mov dword ptr [ecx + 040h], edx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
