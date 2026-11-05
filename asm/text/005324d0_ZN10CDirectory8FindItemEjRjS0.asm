.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public _ZN10CDirectory8FindItemEjRjS0_
public loc_5324e5
public loc_532503
public loc_53250c
.text segment byte public use32 'CODE'
_ZN10CDirectory8FindItemEjRjS0_:
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
push edi
xor edi, edi
test eax, eax
jle short loc_532503
mov ebp, dword ptr [esp + 014h]
xor ebx, ebx
loc_5324e5:
mov eax, dword ptr [esi]
lea ecx, [ebx + eax*1 + 8]
push ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
cmp ebp, eax
je short loc_53250c
mov eax, dword ptr [esi + 8]
inc edi
add ebx, 020h
cmp edi, eax
jl short loc_5324e5
loc_532503:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 0Ch
loc_53250c:
mov edx, dword ptr [esi]
mov ecx, dword ptr [esp + 01Ch]
shl edi, 5
movzx eax, word ptr [edi + edx*1 + 4]
mov dword ptr [ecx], eax
mov edx, dword ptr [esi]
mov eax, dword ptr [edi + edx*1]
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
mov dword ptr [ecx], eax
mov al, 1
pop ebx
ret 0Ch
.text ends
end
