.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic:near
public _ZN11CTagManager14RenderTagForPCEP8RpAtomic
.text segment byte public use32 'CODE'
_ZN11CTagManager14RenderTagForPCEP8RpAtomic:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + 020h]
mov ebx, dword ptr [ecx + 4]
mov edx, dword ptr [ebx + 4]
push edi
push esi
mov dword ptr [esp + 014h], edx
call near ptr _ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic
push esi
movzx edi, al
call near ptr _ZN18CVisibilityPlugins12GetUserValueEP8RpAtomic
movzx eax, ax
imul edi, eax
mov eax, 080808081h
imul edi
add edx, edi
sar edx, 7
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov byte ptr [esp + 01Bh], dl
mov edx, dword ptr [esp + 018h]
push esi
mov dword ptr [ebx + 4], edx
call dword ptr [esi + 048h]
add esp, 0Ch
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
