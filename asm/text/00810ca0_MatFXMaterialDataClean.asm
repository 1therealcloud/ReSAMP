.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16RwTextureDestroyP9RwTexture:near
public _MatFXMaterialDataClean
public loc_810cb2
public loc_810cc2
public loc_810cd1
public loc_810cd6
public loc_810cda
public loc_810cdd
public loc_810cec
public loc_810cf1
public loc_810d0c
.text segment byte public use32 'CODE'
_MatFXMaterialDataClean:
push ebx
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov ebx, 2
lea esi, [ebp + 4]
xor edi, edi
loc_810cb2:
mov eax, dword ptr [esi + 010h]
dec eax
cmp eax, 4
db 077h,036h ; ja 0x810cf1
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x810d0c]
dd offset loc_810d0c
loc_810cc2:
mov eax, dword ptr [esi]
cmp eax, edi
je short loc_810cd1
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
loc_810cd1:
mov eax, dword ptr [esi + 4]
jmp short loc_810cdd
loc_810cd6:
mov eax, dword ptr [esi]
jmp short loc_810cdd
loc_810cda:
mov eax, dword ptr [esi - 4]
loc_810cdd:
cmp eax, edi
je short loc_810cf1
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
jmp short loc_810cf1
loc_810cec:
mov dword ptr [esi - 4], edi
mov dword ptr [esi], edi
loc_810cf1:
add esi, 018h
dec ebx
db 075h,0BBh ; jne 0x810cb2
mov ecx, 0Dh
xor eax, eax
mov edi, ebp
rep stosd
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_810d0c:
dd offset loc_810cc2
dd offset loc_810cd6
dd offset loc_810cf1
dd offset loc_810cda
dd offset loc_810cec
.text ends
end
