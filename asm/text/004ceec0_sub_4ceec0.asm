.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4ce9f0:near
public sub_4ceec0
public loc_4cef05
public loc_4cef26
.text segment byte public use32 'CODE'
sub_4ceec0:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 014h], eax
mov cx, word ptr [edi + 4]
mov word ptr [esi + 0Ch], cx
mov dx, word ptr [edi + 0Ah]
mov word ptr [esi + 02Eh], dx
mov ax, word ptr [edi + 6]
movsx edx, word ptr [esi + 0Ch]
mov word ptr [esi + 02Ch], ax
mov cx, word ptr [edi + 8]
mov word ptr [esi + 0Eh], cx
push edx
mov ecx, esi
call near ptr sub_4ce9f0
xor eax, eax
cmp word ptr [esi + 0Ch], ax
jle short loc_4cef26
xor ecx, ecx
push ebx
loc_4cef05:
mov edx, dword ptr [edi + 0Ch]
mov edx, dword ptr [edx + eax*4]
mov ebx, dword ptr [esi + 010h]
mov dword ptr [ebx + ecx*1 + 010h], edx
mov edx, dword ptr [esi + 010h]
mov dword ptr [edx + ecx*1 + 014h], esi
movsx edx, word ptr [esi + 0Ch]
inc eax
add ecx, 018h
cmp eax, edx
jl short loc_4cef05
pop ebx
loc_4cef26:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
