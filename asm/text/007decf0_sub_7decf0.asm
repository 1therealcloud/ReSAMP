.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7decf0
.text segment byte public use32 'CODE'
sub_7decf0:
mov al, byte ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 010h]
push ebx
mov bl, al
mov bh, bl
push esi
mov eax, ebx
push edi
mov edi, dword ptr [esp + 014h]
mov edx, ecx
shl eax, 010h
mov ax, bx
mov esi, edi
shr ecx, 2
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, esi
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
