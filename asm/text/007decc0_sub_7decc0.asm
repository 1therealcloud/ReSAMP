.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7decc0
.text segment byte public use32 'CODE'
sub_7decc0:
mov ecx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
push edi
mov edi, dword ptr [esp + 010h]
mov eax, ecx
mov edx, edi
shr ecx, 2
rep movsd
mov ecx, eax
mov eax, edx
and ecx, 3
rep movsb
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
