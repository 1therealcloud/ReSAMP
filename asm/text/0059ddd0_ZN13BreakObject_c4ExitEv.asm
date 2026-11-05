.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
extern _ZdlPv:near
public _ZN13BreakObject_c4ExitEv
public loc_59ddf0
public loc_59de0b
public loc_59de1f
public loc_59de2b
public loc_59de38
.text segment byte public use32 'CODE'
_ZN13BreakObject_c4ExitEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
xor ebx, ebx
cmp eax, ebx
je short loc_59de38
mov eax, dword ptr [esi + 4]
push ebp
xor ebp, ebp
cmp eax, ebx
jle short loc_59de2b
push edi
xor edi, edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_59ddf0:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [edi + eax*1 + 054h]
cmp eax, ebx
je short loc_59de0b
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
mov ecx, dword ptr [esi + 8]
add esp, 4
mov dword ptr [edi + ecx*1 + 054h], ebx
loc_59de0b:
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [edi + edx*1 + 050h]
cmp eax, ebx
je short loc_59de1f
push eax
call near ptr _ZdlPv
add esp, 4
loc_59de1f:
mov eax, dword ptr [esi + 4]
inc ebp
add edi, 074h
cmp ebp, eax
jl short loc_59ddf0
pop edi
loc_59de2b:
mov eax, dword ptr [esi + 8]
push eax
call near ptr _ZdlPv
add esp, 4
pop ebp
loc_59de38:
mov byte ptr [esi + 1], bl
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
