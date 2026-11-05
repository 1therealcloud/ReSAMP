.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpD3D9UsageFlagCopy
.text segment byte public use32 'CODE'
__rpD3D9UsageFlagCopy:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax + ecx*1]
mov eax, dword ptr [esp + 4]
mov dword ptr [eax + ecx*1], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
