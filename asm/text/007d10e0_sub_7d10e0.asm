.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d10e0
.text segment byte public use32 'CODE'
sub_7d10e0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 06Ch]
or ecx, 2
mov dword ptr [eax + 06Ch], ecx
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 0B4h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
