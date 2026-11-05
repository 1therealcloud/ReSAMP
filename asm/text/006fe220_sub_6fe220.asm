.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6fe220
.text segment byte public use32 'CODE'
sub_6fe220:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
mov dl, byte ptr [esp + 8]
mov dword ptr [esp + 4], ecx
mov byte ptr [esp + 7], dl
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 4], ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
