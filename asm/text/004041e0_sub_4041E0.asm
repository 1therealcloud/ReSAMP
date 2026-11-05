.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4041E0
.text segment byte public use32 'CODE'
_sub_4041E0:
mov eax, 0C9742400h
mov dword ptr [ecx], 049742400h
mov dword ptr [ecx + 0Ch], 049742400h
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 4], eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
