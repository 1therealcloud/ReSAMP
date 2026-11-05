.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_429a70:near
public sub_42a730
.text segment byte public use32 'CODE'
sub_42a730:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 09B4h]
push 0
push 0447A0000h
push ecx
push eax
call near ptr sub_429a70
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
