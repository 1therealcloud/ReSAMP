.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86DD74__m1C
.text segment byte public use32 'CODE'
CTask_86DD74__m1C:
movzx ecx, byte ptr [ecx + 8]
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 046Ch]
shl ecx, 016h
xor ecx, edx
and ecx, 0400000h
xor edx, ecx
mov dword ptr [eax + 046Ch], edx
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
