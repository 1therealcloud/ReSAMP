.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwStringStreamGetSize:near
public sub_80a9d0
.text segment byte public use32 'CODE'
sub_80a9d0:
mov eax, dword ptr [esp + 4]
push eax
call near ptr __rwStringStreamGetSize
add esp, 4
add eax, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
