.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern sub_4d56f0:near
extern unk_b5f87c:byte
public sub_4d6310
public loc_4d633c
.text segment byte public use32 'CODE'
sub_4d6310:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
push eax
call near ptr sub_4d56f0
add esp, 4
test eax, eax
je short loc_4d633c
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr [esp + 010h]
add esp, 4
cmp eax, ecx
jne short loc_4d633c
mov dword ptr ds:[unk_b5f87c], esi
loc_4d633c:
pop esi
ret
db 090h,090h
.text ends
end
