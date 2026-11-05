.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z15GetAtomicListCBP8RpAtomicPv
.text segment byte public use32 'CODE'
_Z15GetAtomicListCBP8RpAtomicPv:
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov eax, dword ptr [esp + 4]
mov dword ptr [edx], eax
add dword ptr [ecx], 4
ret
.text ends
end
