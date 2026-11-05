.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic
.text segment byte public use32 'CODE'
_Z19RpClumpRemoveAtomicP7RpClumpP8RpAtomic:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 044h]
mov edx, dword ptr [eax + 040h]
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax + 040h]
mov edx, dword ptr [eax + 044h]
mov dword ptr [ecx + 4], edx
mov dword ptr [eax + 03Ch], 0
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
