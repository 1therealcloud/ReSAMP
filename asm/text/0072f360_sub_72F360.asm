.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_72F360
.text segment byte public use32 'CODE'
_sub_72F360:
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 044h], eax
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
