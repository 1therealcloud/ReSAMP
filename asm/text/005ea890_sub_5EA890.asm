.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5EA890
.text segment byte public use32 'CODE'
_sub_5EA890:
mov eax, dword ptr [ecx]
mov ecx, dword ptr [esp + 8]
lea edx, [eax + ecx*4]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax], edx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
