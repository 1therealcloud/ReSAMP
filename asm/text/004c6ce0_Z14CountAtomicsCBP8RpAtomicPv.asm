.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z14CountAtomicsCBP8RpAtomicPv
.text segment byte public use32 'CODE'
_Z14CountAtomicsCBP8RpAtomicPv:
mov eax, dword ptr [esp + 8]
inc dword ptr [eax]
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h
.text ends
end
