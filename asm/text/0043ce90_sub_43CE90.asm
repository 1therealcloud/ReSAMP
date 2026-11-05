.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_43CE90
.text segment byte public use32 'CODE'
_sub_43CE90:
movsx eax, byte ptr [ecx + 0718h]
imul eax, eax, 01Ch
lea eax, [eax + ecx*1 + 05A0h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
