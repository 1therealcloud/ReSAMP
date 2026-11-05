.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4CE880
.text segment byte public use32 'CODE'
_sub_4CE880:
movzx eax, word ptr [ecx + 4]
test dword ptr [esp + 4], eax
setne al
ret 4
db 090h,090h
.text ends
end
