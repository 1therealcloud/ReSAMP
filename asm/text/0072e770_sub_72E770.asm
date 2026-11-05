.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72E770
.text segment byte public use32 'CODE'
_sub_72E770:
mov edx, dword ptr [esp + 4]
lea eax, [ecx + 018h]
mov dword ptr [ecx + 010h], eax
xor eax, eax
mov dword ptr [ecx + 02Ch], ecx
mov dword ptr [ecx + 030h], edx
mov dword ptr [ecx + 034h], eax
mov dword ptr [ecx + 038h], eax
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
