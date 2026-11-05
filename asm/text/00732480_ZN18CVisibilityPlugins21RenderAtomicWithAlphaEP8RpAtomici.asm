.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
public _ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici
public loc_7324b0
public loc_7324ca
public loc_7324d2
public loc_7324e0
public loc_7324f1
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins21RenderAtomicWithAlphaEP8RpAtomici:
sub esp, 098h
push ebx
push ebp
mov ebp, dword ptr [esp + 0A4h]
push esi
push edi
mov edi, dword ptr [ebp + 018h]
mov ebx, dword ptr [edi + 8]
mov eax, ebx
or eax, 040h
mov dword ptr [edi + 8], eax
mov eax, dword ptr [edi + 024h]
xor esi, esi
test eax, eax
jle short loc_7324d2
mov edx, dword ptr [esp + 0B0h]
nop
loc_7324b0:
mov ecx, dword ptr [edi + 020h]
mov eax, dword ptr [ecx + esi*4]
mov cl, byte ptr [eax + 7]
add eax, 4
mov byte ptr [esp + esi*1 + 010h], cl
movzx ecx, cl
cmp ecx, edx
jle short loc_7324ca
mov byte ptr [eax + 3], dl
loc_7324ca:
mov eax, dword ptr [edi + 024h]
inc esi
cmp esi, eax
jl short loc_7324b0
loc_7324d2:
push ebp
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
test esi, esi
je short loc_7324f1
nop
loc_7324e0:
mov edx, dword ptr [edi + 020h]
mov eax, dword ptr [edx + esi*4 - 4]
mov cl, byte ptr [esp + esi*1 + 0Fh]
dec esi
mov byte ptr [eax + 7], cl
jne short loc_7324e0
loc_7324f1:
mov dword ptr [edi + 8], ebx
pop edi
pop esi
pop ebp
pop ebx
add esp, 098h
ret
db 090h
.text ends
end
