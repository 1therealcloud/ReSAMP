.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwRGBAToPixelP6RwRGBAi:near
extern pDst:byte
extern unk_bd0170:byte
extern unk_bd0171:byte
extern unk_bd0172:byte
public _Z33CopyCameraRasterScanlineToTextureP8RwRasterijj
public loc_5d0590
public loc_5d05e1
.text segment byte public use32 'CODE'
_Z33CopyCameraRasterScanlineToTextureP8RwRasterijj:
push ebp
mov ebp, esp
push esi
mov esi, dword ptr [ebp + 010h]
push edi
mov edi, dword ptr [ebp + 014h]
cmp esi, edi
jae short loc_5d05e1
push ebx
mov ebx, dword ptr [ebp + 8]
jmp short loc_5d0590
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d0590:
mov al, byte ptr [esi*4 + unk_bd0170]
mov cl, byte ptr [esi*4 + unk_bd0171]
mov dl, byte ptr [esi*4 + unk_bd0172]
mov byte ptr [ebp + 010h], al
xor eax, eax
mov ah, byte ptr [ebx + 023h]
mov byte ptr [ebp + 011h], cl
lea ecx, [ebp + 010h]
mov byte ptr [ebp + 012h], dl
mov byte ptr [ebp + 013h], 0FFh
push eax
push ecx
call near ptr _Z13RwRGBAToPixelP6RwRGBAi
mov edx, dword ptr ds:[pDst]
mov dword ptr [edx], eax
mov edx, dword ptr ds:[pDst]
add edx, 4
add esp, 8
inc esi
cmp esi, edi
mov dword ptr ds:[pDst], edx
jb short loc_5d0590
pop ebx
loc_5d05e1:
pop edi
mov al, 1
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
