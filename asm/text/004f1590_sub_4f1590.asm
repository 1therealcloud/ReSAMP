.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_4e0940:near
public sub_4f1590
public loc_4f15b8
.text segment byte public use32 'CODE'
sub_4f1590:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 010h]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
push edi
mov byte ptr [esi + 011h], bl
je short loc_4f15b8
mov edi, dword ptr [esi + 0Ch]
cmp edi, ebx
je short loc_4f15b8
mov ecx, edi
call near ptr sub_4e0940
push edi
call near ptr _ZdlPv
add esp, 4
loc_4f15b8:
pop edi
mov byte ptr [esi + 010h], bl
pop esi
pop ebx
ret
db 090h
.text ends
end
