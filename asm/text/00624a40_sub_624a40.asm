.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPed__GetWantedLevel:near
extern _rand:near
extern g_blendDist_:byte
extern sub_61d6f0:near
extern unk_858b8c:byte
extern unk_858c7c:byte
extern unk_858c98:byte
extern unk_c17154:byte
public sub_624a40
public loc_624a6c
public loc_624ad4
public loc_624ade
public loc_624af9
public loc_624b19
.text segment byte public use32 'CODE'
sub_624a40:
push ebx
push esi
mov esi, ecx
mov al, byte ptr [esi + 024h]
movsx ecx, al
sub ecx, 4
imul ecx, ecx, 088h
cmp al, 4
mov bl, byte ptr [ecx + unk_c17154]
push edi
mov edi, dword ptr [esp + 010h]
jle short loc_624a6c
cmp al, 7
jg short loc_624a6c
and bl, byte ptr [edi + 072Eh]
loc_624a6c:
call near ptr _rand
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c7c]
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c98]
fnstsw ax
test ah, 041h
jne short loc_624ade
test bl, 2
je short loc_624ade
test bl, 040h
je short loc_624ad4
mov esi, dword ptr [esi + 018h]
test esi, esi
je short loc_624ad4
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 3
jne short loc_624ad4
mov eax, dword ptr [esi + 0480h]
test eax, eax
je short loc_624ad4
mov ecx, esi
call near ptr CPed__GetWantedLevel
test eax, eax
jle short loc_624ad4
fld dword ptr [esi + 0540h]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
je short loc_624af9
loc_624ad4:
pop edi
pop esi
mov ax, 2
pop ebx
ret 4
loc_624ade:
push edi
mov ecx, esi
call near ptr sub_61d6f0
test al, al
je short loc_624af9
test bl, 4
je short loc_624af9
pop edi
pop esi
mov ax, 3
pop ebx
ret 4
loc_624af9:
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 041h
jne short loc_624b19
test bl, 1
je short loc_624b19
pop edi
pop esi
mov ax, 1
pop ebx
ret 4
loc_624b19:
pop edi
pop esi
xor ax, ax
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
