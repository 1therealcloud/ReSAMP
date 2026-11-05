.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?expand_right_edge@D3DX@@YGXPAPAEHII@Z
public loc_5c7a10
public loc_5c7a45
public loc_5c7a46
.text segment byte public use32 'CODE'
?expand_right_edge@D3DX@@YGXPAPAEHII@Z:
mov ecx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 014h]
sub ebp, ecx
test ebp, ebp
jle short loc_5c7a46
mov eax, dword ptr [esp + 0Ch]
push esi
xor esi, esi
test eax, eax
jle short loc_5c7a45
push ebx
push edi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5c7a10:
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [eax + esi*4]
add edi, dword ptr [esp + 01Ch]
mov al, byte ptr [edi - 1]
mov bl, al
mov bh, bl
mov ecx, ebp
mov edx, ecx
shr ecx, 2
mov eax, ebx
shl eax, 010h
mov ax, bx
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [esp + 018h]
inc esi
cmp esi, eax
jl short loc_5c7a10
pop edi
pop ebx
loc_5c7a45:
pop esi
loc_5c7a46:
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
