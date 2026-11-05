.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern sub_5f69e0:near
extern unk_c09928:byte
public _ZN4CPed12CanBeDeletedEv
public loc_5df147
public loc_5df14b
.text segment byte public use32 'CODE'
_ZN4CPed12CanBeDeletedEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne short loc_5df147
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add esp, 4
push esi
add ecx, offset unk_c09928
call near ptr sub_5f69e0
test al, al
jne short loc_5df147
movzx eax, byte ptr [esi + 0484h]
dec eax
je short loc_5df14b
dec eax
je short loc_5df147
dec eax
jne short loc_5df14b
loc_5df147:
xor al, al
pop esi
ret
loc_5df14b:
mov al, 1
pop esi
ret
db 090h
.text ends
end
