.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _toupper:near
public ?RegisterHash@D3DXShader@@YGIPBD@Z
public loc_76fa6a
public loc_76fa8d
public loc_76fa8f
.text segment byte public use32 'CODE'
?RegisterHash@D3DXShader@@YGIPBD@Z:
push esi
mov esi, dword ptr [esp + 8]
push edi
xor edi, edi
test esi, esi
je short loc_76fa8d
mov al, byte ptr [esi]
test al, al
je short loc_76fa8d
loc_76fa6a:
movsx eax, al
push eax
call near ptr _toupper
imul edi, edi, 013h
add edi, eax
inc esi
mov al, byte ptr [esi]
test al, al
pop ecx
jne short loc_76fa6a
push 7
mov eax, edi
xor edx, edx
pop ecx
div ecx
mov eax, edx
jmp short loc_76fa8f
loc_76fa8d:
xor eax, eax
loc_76fa8f:
pop edi
pop esi
ret 4
.text ends
end
