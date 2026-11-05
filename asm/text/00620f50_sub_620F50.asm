.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_620F50
.text segment byte public use32 'CODE'
_sub_620F50:
mov eax, dword ptr [esp + 4]
and dword ptr [eax + 0474h], 0FFBFFFFFh
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
