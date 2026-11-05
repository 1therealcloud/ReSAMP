.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_8846d8:byte
public _TextureDefaultMipmapName
public loc_7f409f
public loc_7f40a1
public loc_7f40e9
.text segment byte public use32 'CODE'
_TextureDefaultMipmapName:
push ecx
mov eax, dword ptr [esp + 010h]
db 0C6h,044h,024h,00h,06Dh ; mov byte ptr [esp], 0x6d
test al, al
jbe short loc_7f409f
cmp al, 010h
jae short loc_7f409f
and eax, 0FFh
mov al, byte ptr [eax + unk_8846d8]
jmp short loc_7f40a1
loc_7f409f:
xor al, al
loc_7f40a1:
test al, al
mov byte ptr [esp + 1], al
mov byte ptr [esp + 2], 0
je short loc_7f40e9
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[_RwEngineInstance]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push ecx
call dword ptr [edx + 0100h]
mov eax, dword ptr [esp + 014h]
add esp, 8
test eax, eax
je short loc_7f40e9
cmp byte ptr [eax], 0
je short loc_7f40e9
mov edx, dword ptr ds:[_RwEngineInstance]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
push eax
call dword ptr [edx + 0100h]
add esp, 8
loc_7f40e9:
mov eax, 1
pop ecx
ret
.text ends
end
