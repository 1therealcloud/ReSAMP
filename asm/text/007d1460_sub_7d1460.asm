.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1460
.text segment byte public use32 'CODE'
sub_7d1460:
mov eax, dword ptr [esp + 4]
or dword ptr [eax + 070h], 020h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
