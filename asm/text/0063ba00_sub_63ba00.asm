.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern dummy_6D3020:near
extern sub_64e550:near
public sub_63ba00
public loc_63ba75
public loc_63ba97
.text segment byte public use32 'CODE'
sub_63ba00:
push ecx
push esi
push edi
mov esi, ecx
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 0Ch]
push 1
push eax
push ecx
call near ptr sub_64e550
mov ecx, dword ptr [esi + 0Ch]
mov byte ptr [esp + 014h], al
mov edx, dword ptr [esp + 014h]
add esp, 0Ch
push edx
mov byte ptr [esi + 020h], al
call near ptr dummy_6D3020
mov eax, dword ptr [esi + 0Ch]
mov edi, dword ptr [esp + 010h]
mov byte ptr [esi + 021h], 1
inc byte ptr [eax + 0485h]
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je short loc_63ba75
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_63ba75
mov eax, dword ptr [esi + 0Ch]
cmp edi, dword ptr [eax + 0460h]
jne short loc_63ba75
mov cl, byte ptr [esi + 018h]
test cl, cl
je short loc_63ba75
mov byte ptr [eax + 03D0h], 0
mov ecx, dword ptr [esi + 0Ch]
mov byte ptr [ecx + 03BAh], 0
loc_63ba75:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_63ba97
mov esi, dword ptr [esi + 0Ch]
cmp edi, dword ptr [esi + 0460h]
jne short loc_63ba97
mov dl, byte ptr [esi + 036h]
and dl, 7
or dl, 048h
mov byte ptr [esi + 036h], dl
loc_63ba97:
pop edi
pop esi
pop ecx
ret 4
db 090h,090h,090h
.text ends
end
