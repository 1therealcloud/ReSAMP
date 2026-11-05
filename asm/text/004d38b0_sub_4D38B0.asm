.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncpy:near
public _sub_4D38B0
.text segment byte public use32 'CODE'
_sub_4D38B0:
mov eax, dword ptr [esp + 4]
push 010h
push eax
push ecx
call near ptr strncpy
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
