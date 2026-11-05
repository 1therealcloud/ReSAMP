.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1820
.text segment byte public use32 'CODE'
sub_7d1820:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 060h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
