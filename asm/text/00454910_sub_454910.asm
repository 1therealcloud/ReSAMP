.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_454910
.text segment byte public use32 'CODE'
_sub_454910:
mov eax, dword ptr [esp + 4]
test dword ptr [ecx + 018h], eax
setne al
ret 4
db 090h,090h,090h
.text ends
end
