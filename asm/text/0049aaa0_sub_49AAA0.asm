.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_49AAA0
.text segment byte public use32 'CODE'
_sub_49AAA0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [ecx + 05Ch]
shl eax, 5
lea eax, [ecx + eax*1 + 0B4h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
