.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b32c6:near
public sub_7a8fa8
.text segment byte public use32 'CODE'
sub_7a8fa8:
mov eax, dword ptr [ecx + 030h]
and eax, 0FFFFh
mov edx, 0100h
cmp edx, eax
sbb eax, eax
neg eax
mov dword ptr [ecx + 0E8h], eax
jmp near ptr sub_7b32c6
.text ends
end
