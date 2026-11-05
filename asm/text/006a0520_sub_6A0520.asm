.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_6A0520
.text segment byte public use32 'CODE'
_sub_6A0520:
mov edx, ecx
push edi
xor eax, eax
mov ecx, 6
mov edi, edx
rep stosd
mov eax, edx
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
