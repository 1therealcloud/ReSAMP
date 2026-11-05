.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jzero_far@D3DX@@YGXPAXI@Z
.text segment byte public use32 'CODE'
?jzero_far@D3DX@@YGXPAXI@Z:
mov ecx, dword ptr [esp + 8]
mov edx, ecx
push edi
mov edi, dword ptr [esp + 8]
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
pop edi
ret
db 090h,090h,090h,090h,090h
.text ends
end
