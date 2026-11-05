.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _85A8B4__m8
.text segment byte public use32 'CODE'
_85A8B4__m8:
mov eax, dword ptr [esp + 018h]
mov byte ptr [eax + 028h], 1
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
