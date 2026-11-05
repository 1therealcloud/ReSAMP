.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b0d9c:near
public sub_7b1253
.text segment byte public use32 'CODE'
sub_7b1253:
mov edx, dword ptr [ecx + 098h]
and dword ptr [ecx + 0F0h], 0
push 0
mov eax, 080000h
push eax
push dword ptr [edx + 8]
push 0E0000h
push eax
call near ptr sub_7b0d9c
ret
.text ends
end
