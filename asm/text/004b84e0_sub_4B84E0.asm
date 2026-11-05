.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4B84E0
.text segment byte public use32 'CODE'
_sub_4B84E0:
movzx eax, word ptr [ecx + 0Ah]
test dword ptr [esp + 4], eax
setne al
ret 4
db 090h,090h
.text ends
end
