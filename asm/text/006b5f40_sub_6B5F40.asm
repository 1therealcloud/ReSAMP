.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6B5F40
.text segment byte public use32 'CODE'
_sub_6B5F40:
mov eax, dword ptr [esp + 0Ch]
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
