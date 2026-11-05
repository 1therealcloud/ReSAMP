.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4ce9f0:near
public _sub_4CEE40
public loc_4cee86
public loc_4ceeac
.text segment byte public use32 'CODE'
_sub_4CEE40:
push ebx
mov ebx, ecx
push ebp
mov ebp, dword ptr [esp + 0Ch]
mov eax, dword ptr [ebp + 014h]
mov dword ptr [ebx + 014h], eax
mov cx, word ptr [ebp + 0Ch]
mov word ptr [ebx + 0Ch], cx
mov dx, word ptr [ebp + 02Eh]
mov word ptr [ebx + 02Eh], dx
mov ax, word ptr [ebp + 02Ch]
movsx edx, word ptr [ebx + 0Ch]
mov word ptr [ebx + 02Ch], ax
mov cx, word ptr [ebp + 0Eh]
mov word ptr [ebx + 0Eh], cx
push edx
mov ecx, ebx
call near ptr sub_4ce9f0
xor edx, edx
cmp word ptr [ebx + 0Ch], dx
jle short loc_4ceeac
push esi
xor eax, eax
push edi
loc_4cee86:
mov esi, dword ptr [ebp + 010h]
mov edi, dword ptr [ebx + 010h]
add esi, eax
add edi, eax
mov ecx, 6
rep movsd
mov ecx, dword ptr [ebx + 010h]
mov dword ptr [ecx + eax*1 + 014h], ebx
movsx ecx, word ptr [ebx + 0Ch]
inc edx
add eax, 018h
cmp edx, ecx
jl short loc_4cee86
pop edi
pop esi
loc_4ceeac:
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
