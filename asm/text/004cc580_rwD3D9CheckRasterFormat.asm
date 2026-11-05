.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwD3D9CheckValid??Texture:near
extern unk_85c674:byte
public __rwD3D9CheckRasterFormat
.text segment byte public use32 'CODE'
__rwD3D9CheckRasterFormat:
mov ecx, dword ptr [esp + 8]
mov al, cl
push esi
mov esi, dword ptr [esp + 8]
and al, 7
mov byte ptr [esi + 020h], al
movzx eax, al
mov dl, cl
push ecx
and dl, 0F8h
push eax
mov byte ptr [esi + 021h], dl
call near ptr __rwD3D9CheckValid??Texture
shr eax, 8
mov byte ptr [esi + 023h], al
and eax, 0Fh
movzx ecx, byte ptr [eax*8 + unk_85c674]
add esp, 8
mov dword ptr [esi + 014h], ecx
mov eax, 1
pop esi
ret
.text ends
end
