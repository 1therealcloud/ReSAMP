.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_731790
.text segment byte public use32 'CODE'
_sub_731790:
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 4]
movzx eax, byte ptr [ecx + eax*1]
and eax, 07Fh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
