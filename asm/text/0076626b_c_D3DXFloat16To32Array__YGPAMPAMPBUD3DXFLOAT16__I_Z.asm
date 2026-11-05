.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXFloat16To32Array@@YGPAMPAMPBUD3DXFLOAT16@@I@Z
public loc_766286
public loc_7662a6
public loc_7662a9
public loc_7662c9
public loc_7662cd
public loc_7662d8
public loc_7662fa
public loc_766308
.text segment byte public use32 'CODE'
?c_D3DXFloat16To32Array@@YGPAMPAMPBUD3DXFLOAT16@@I@Z:
push ebp
mov ebp, esp
push ebx
xor ebx, ebx
cmp dword ptr [ebp + 010h], ebx
jbe near ptr loc_766308
push esi
push edi
mov esi, 03FFh
mov eax, 0400h
loc_766286:
mov ecx, dword ptr [ebp + 0Ch]
mov dx, word ptr [ecx + ebx*2]
movzx ecx, dx
test ecx, 0FFFF7C00h
jne short loc_7662d8
db 066h,085h,0D6h ; test si, dx
je short loc_7662cd
push -0Eh
mov edx, ecx
pop edi
and edx, esi
jmp short loc_7662a9
loc_7662a6:
dec edi
shl edx, 1
loc_7662a9:
db 085h,0D0h ; test eax, edx
je short loc_7662a6
and ecx, 0FFFF8080h
shl ecx, 3
or ecx, edx
and ecx, 0FFFFFBFFh
add edi, 07Fh
shl ecx, 0Dh
shl edi, 017h
or ecx, edi
loc_7662c9:
mov edx, ecx
jmp short loc_7662fa
loc_7662cd:
and ecx, 0FFFF8000h
shl ecx, 010h
jmp short loc_7662c9
loc_7662d8:
mov edx, ecx
mov edi, ecx
and edx, 0FFFF8000h
shr ecx, 0Ah
shl edx, 3
and ecx, 01Fh
and edi, esi
or edx, edi
add ecx, 070h
shl edx, 0Dh
shl ecx, 017h
or edx, ecx
loc_7662fa:
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx + ebx*4], edx
inc ebx
cmp ebx, dword ptr [ebp + 010h]
jb short loc_766286
pop edi
pop esi
loc_766308:
mov eax, dword ptr [ebp + 8]
pop ebx
pop ebp
ret 0Ch
.text ends
end
