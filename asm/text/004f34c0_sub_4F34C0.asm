.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4F34C0
.text segment byte public use32 'CODE'
_sub_4F34C0:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [ecx]
lea edx, [eax*4]
mov eax, dword ptr [esp + 4]
sub ecx, edx
mov dword ptr [eax], ecx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
