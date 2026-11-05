.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK16CPedIntelligence13GetTaskUseGunEv:near
public _ZN4CPad9GetWeaponEP10CPlayerPed
public loc_540197
public loc_54019d
public loc_5401e6
public loc_5401f0
public loc_5401f2
public loc_5401fe
public loc_540213
public loc_540227
public loc_540231
public loc_540235
public loc_54023c
.text segment byte public use32 'CODE'
_ZN4CPad9GetWeaponEP10CPlayerPed:
push esi
mov esi, ecx
cmp word ptr [esi + 010Eh], 0
jne short loc_540197
mov al, byte ptr [esi + 011Bh]
test al, al
je short loc_54019d
loc_540197:
xor eax, eax
pop esi
ret 4
loc_54019d:
push ebx
push edi
mov edi, dword ptr [esp + 010h]
xor bl, bl
test edi, edi
je short loc_5401f2
mov ecx, dword ptr [edi + 047Ch]
call near ptr _ZNK16CPedIntelligence13GetTaskUseGunEv
test eax, eax
jne short loc_5401f0
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_5401e6
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FEh
je short loc_5401f0
loc_5401e6:
mov eax, dword ptr [edi + 0FCh]
test eax, eax
je short loc_5401f2
loc_5401f0:
mov bl, 1
loc_5401f2:
mov al, byte ptr [esi + 011Ch]
test al, al
je short loc_5401fe
xor bl, bl
loc_5401fe:
movzx ecx, word ptr [esi + 010Ah]
xor eax, eax
cmp ecx, 3
db 077h,029h ; ja 0x540235
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x54023c]
dd offset loc_54023c
loc_540213:
test bl, bl
movsx eax, word ptr [esi + 022h]
je short loc_540235
movsx ecx, word ptr [esi + 8]
pop edi
pop ebx
add eax, ecx
pop esi
ret 4
loc_540227:
movsx eax, word ptr [esi + 020h]
pop edi
pop ebx
pop esi
ret 4
loc_540231:
movsx eax, word ptr [esi + 0Ch]
loc_540235:
pop edi
pop ebx
pop esi
ret 4
nop
loc_54023c:
dd offset loc_540213
dd offset loc_540213
dd offset loc_540227
dd offset loc_540231
nop
nop
nop
nop
.text ends
end
