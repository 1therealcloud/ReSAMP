.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1380
.text segment byte public use32 'CODE'
sub_7d1380:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 070h]
add eax, 0181h
or ecx, 8
mov dword ptr [eax - 0111h], ecx
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov cl, byte ptr [ecx + 4]
mov byte ptr [eax + 4], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
