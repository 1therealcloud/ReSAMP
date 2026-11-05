.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6B5750
.text segment byte public use32 'CODE'
_sub_6B5750:
movzx eax, byte ptr [esp + 4]
shl eax, 6
lea eax, [eax + ecx*1 + 08F54h]
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
