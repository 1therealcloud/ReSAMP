.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ded30
.text segment byte public use32 'CODE'
sub_7ded30:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 01E8h], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 01ECh], edx
mov dword ptr [eax + 01F0h], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
