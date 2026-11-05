.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _pl253F2F8_write
.text segment byte public use32 'CODE'
_pl253F2F8_write:
mov eax, dword ptr [esp + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
