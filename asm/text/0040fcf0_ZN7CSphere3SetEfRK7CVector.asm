.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CSphere3SetEfRK7CVector
.text segment byte public use32 'CODE'
_ZN7CSphere3SetEfRK7CVector:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [edx]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
ret 8
db 090h,090h
.text ends
end
