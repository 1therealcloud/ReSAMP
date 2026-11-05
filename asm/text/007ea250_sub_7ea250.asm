.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7ea250
.text segment byte public use32 'CODE'
sub_7ea250:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 4]
mov ecx, edx
push ebx
push esi
mov esi, dword ptr [esp + 010h]
mov ebx, ecx
push edi
mov edi, dword ptr [eax + 028h]
shr ecx, 2
rep movsd
mov ecx, ebx
and ecx, 3
rep movsb
mov ecx, dword ptr [eax + 028h]
pop edi
add ecx, edx
pop esi
mov dword ptr [eax + 034h], ecx
mov dword ptr [eax + 030h], ecx
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
