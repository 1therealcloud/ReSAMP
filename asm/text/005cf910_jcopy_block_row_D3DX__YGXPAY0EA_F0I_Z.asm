.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?jcopy_block_row@D3DX@@YGXPAY0EA@F0I@Z
.text segment byte public use32 'CODE'
?jcopy_block_row@D3DX@@YGXPAY0EA@F0I@Z:
mov ecx, dword ptr [esp + 0Ch]
shl ecx, 7
push esi
mov esi, dword ptr [esp + 8]
mov eax, ecx
push edi
mov edi, dword ptr [esp + 010h]
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
