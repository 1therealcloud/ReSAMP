.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _85A89C__m4
.text segment byte public use32 'CODE'
_85A89C__m4:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 8]
add ecx, 8
push edx
call dword ptr [eax + 4]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
