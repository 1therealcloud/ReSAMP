.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpD3D9VertexDeclarationInstColor
public loc_754afe
public loc_754b2a
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationInstColor:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 014h]
or cl, 0FFh
test edi, edi
jle short loc_754b2a
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
add eax, 3
loc_754afe:
xor edx, edx
xor ebx, ebx
mov dl, byte ptr [eax - 3]
mov bl, byte ptr [eax - 2]
mov dh, byte ptr [eax]
add eax, 4
shl edx, 8
or edx, ebx
xor ebx, ebx
mov bl, byte ptr [eax - 5]
shl edx, 8
or edx, ebx
mov dword ptr [esi], edx
mov bl, byte ptr [eax - 4]
and cl, bl
add esi, ebp
dec edi
jne short loc_754afe
pop ebp
pop ebx
loc_754b2a:
xor eax, eax
cmp cl, 0FFh
pop edi
pop esi
setne al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
