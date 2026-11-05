.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_446FC0
.text segment byte public use32 'CODE'
_sub_446FC0:
movzx eax, byte ptr [esp + 4]
imul eax, eax, 0E0h
lea eax, [eax + ecx*1 + 014h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
