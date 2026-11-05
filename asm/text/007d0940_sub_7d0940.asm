.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d0940
.text segment byte public use32 'CODE'
sub_7d0940:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and ecx, eax
mov dword ptr [edx + 0150h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
