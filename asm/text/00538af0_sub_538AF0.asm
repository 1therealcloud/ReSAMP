.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_538AF0
.text segment byte public use32 'CODE'
_sub_538AF0:
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [esp + 4]
fstp dword ptr [eax + 4]
mov dword ptr [eax], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
