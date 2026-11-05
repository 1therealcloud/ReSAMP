.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CStreamingInfo16SetCdPosnAndSizeEjj
.text segment byte public use32 'CODE'
_ZN14CStreamingInfo16SetCdPosnAndSizeEjj:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 0Ch], edx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
