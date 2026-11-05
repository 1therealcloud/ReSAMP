.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strncpy:near
public _sub_5B3490
.text segment byte public use32 'CODE'
_sub_5B3490:
mov eax, dword ptr [esp + 4]
push 8
push eax
add ecx, 032h
push ecx
call near ptr strncpy
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
