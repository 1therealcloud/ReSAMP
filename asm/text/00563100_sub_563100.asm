.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_563100
.text segment byte public use32 'CODE'
_sub_563100:
mov eax, dword ptr [ecx + 01Ch]
shr eax, 6
and eax, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
