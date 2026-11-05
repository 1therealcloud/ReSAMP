.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e10a0:near
public sub_7d2e10
.text segment byte public use32 'CODE'
sub_7d2e10:
push 0
push 0
push 0
call near ptr sub_7e10a0
mov ecx, dword ptr [esp + 010h]
add esp, 0Ch
mov dword ptr [ecx + 0110h], eax
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
