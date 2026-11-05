.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5B34E0
.text segment byte public use32 'CODE'
_sub_5B34E0:
fild dword ptr [esp + 4]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 040h], eax
fstp dword ptr [ecx + 058h]
mov dword ptr [ecx + 044h], edx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
