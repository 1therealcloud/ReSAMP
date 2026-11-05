.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CShoppingItem__ItemsSaved:byte
extern _Z16FindPlayerWantedi:near
extern _ZN15CPedClothesDesc18SetTextureAndModelEjji:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed13GetWeaponSlotE11eWeaponType:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN6CStats10ModifyStatEtf:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CWanted29ClearWantedLevelAndGoOnParoleEv:near
extern _ZN8CClothes20GetTextureDependencyEi:near
extern _ZN9CShopping12GetItemIndexEj:near
extern _ZN9CShopping12ms_numPricesE:byte
extern _ZN9CShopping13ms_bHasBoughtE:byte
extern _ZN9CShopping3BuyEji_0:near
extern _ZN9CShopping7ms_keysE:byte
extern _getShoppingItemPrice:near
extern _savedPlayerShoppingItems:byte
extern sub_49be70:near
extern sub_49bef0:near
extern unk_a974d0:byte
extern unk_a974d1:byte
extern unk_a974d2:byte
extern unk_a974d3:byte
extern unk_a986f0:byte
extern unk_a986f8:byte
extern unk_a986fc:byte
extern unk_a9a7c8:byte
extern unk_b7ce50:byte
extern unk_b7cee8:byte
public _ZN9CShopping3BuyEji
public loc_49bf90
public loc_49bfa4
public loc_49bfa7
public loc_49bfb5
public loc_49bfca
public loc_49bffb
public loc_49c079
public loc_49c080
public loc_49c09c
public loc_49c0af
public loc_49c0e0
public loc_49c12e
public loc_49c15f
public loc_49c180
public loc_49c198
public loc_49c1c7
public loc_49c1dc
public loc_49c1fe
public loc_49c23c
public loc_49c25d
public loc_49c268
.text segment byte public use32 'CODE'
_ZN9CShopping3BuyEji:
mov edx, dword ptr ds:[_ZN9CShopping12ms_numPricesE]
sub esp, 8
push ebx
push ebp
push esi
xor eax, eax
test edx, edx
push edi
jle short loc_49bfa4
mov ecx, offset unk_a986f0
jmp short loc_49bf90
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_49bf90:
mov esi, dword ptr [esp + 01Ch]
cmp dword ptr [ecx], esi
db 0Fh,084h,0DDh,00h,00h,00h ; je 0x49c079
inc eax
add ecx, 018h
cmp eax, edx
jl short loc_49bf90
loc_49bfa4:
or ebx, 0FFFFFFFFh
loc_49bfa7:
lea ebx, [ebx + ebx*2]
xor esi, esi
shl ebx, 3
mov eax, dword ptr [ebx + unk_a986f0]
loc_49bfb5:
cmp dword ptr [esi*4 + _ZN9CShopping7ms_keysE], eax
je short loc_49bfca
inc esi
cmp esi, 0230h
jl short loc_49bfb5
or esi, 0FFFFFFFFh
loc_49bfca:
movzx ebp, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ebp, ebp, 0190h
mov edi, dword ptr [ebp + _ZN6CWorld7PlayersE]
mov eax, dword ptr [edi + 0480h]
mov ecx, dword ptr [eax + 4]
mov al, byte ptr ds:[CShoppingItem__ItemsSaved]
test al, al
mov dword ptr [esp + 010h], ecx
je short loc_49bffb
mov dword ptr [esp + 010h], offset _savedPlayerShoppingItems
loc_49bffb:
mov edx, dword ptr [esp + 01Ch]
push edx
call near ptr _getShoppingItemPrice
mov ecx, dword ptr [ebp + unk_b7ce50]
sub ecx, eax
mov dword ptr [esp + 018h], eax
movsx eax, byte ptr [esi*4 + unk_a974d1]
mov dword ptr [ebp + unk_b7ce50], ecx
movsx ecx, byte ptr [esi*4 + unk_a974d0]
push eax
push ecx
call near ptr sub_49be70
movsx edx, byte ptr [esi*4 + unk_a974d3]
movsx eax, byte ptr [esi*4 + unk_a974d2]
push edx
push eax
call near ptr sub_49be70
fild dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 028h]
push ebp
push 03Eh
call near ptr _ZN6CStats10ModifyStatEtf
mov eax, dword ptr ds:[unk_a9a7c8]
add esp, 01Ch
dec eax
cmp eax, 8
mov byte ptr [esi + _ZN9CShopping13ms_bHasBoughtE], 1
db 0Fh,087h,0EBh,01h,00h,00h ; ja 0x49c25d
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x49c268]
dd offset loc_49c268
loc_49c079:
mov ebx, eax
db 0E9h,027h,0FFh,0FFh,0FFh ; jmp 0x49bfa7
loc_49c080:
push ebp
push 037h
call near ptr _ZN6CStats10ModifyStatEtf
mov edi, dword ptr [esp + 024h]
add esp, 8
call near ptr _ZN9CShopping3BuyEji_0
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_49c09c:
push ebp
push 037h
call near ptr _ZN6CStats10ModifyStatEtf
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_49c0af:
push ebp
push 0Eh
call near ptr _ZN6CStats10ModifyStatEtf
mov ecx, dword ptr [ebx + unk_a986fc]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [edx + ecx*4 + 028h]
add esp, 8
test eax, eax
je short loc_49c0e0
push 0
push eax
call near ptr _ZN9CShopping12GetItemIndexEj
add esp, 4
push eax
call near ptr sub_49bef0
add esp, 8
loc_49c0e0:
mov eax, dword ptr [ebx + unk_a986fc]
mov ecx, dword ptr [ebx + unk_a986f8]
mov edx, dword ptr [esp + 01Ch]
push eax
mov eax, dword ptr [edi + 0480h]
push ecx
mov ecx, dword ptr [eax + 4]
push edx
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEjji
mov ecx, dword ptr [ebx + unk_a986fc]
push ecx
call near ptr _ZN8CClothes20GetTextureDependencyEi
add esp, 4
test eax, eax
je short loc_49c180
cmp eax, 3
je short loc_49c180
cmp eax, 1
je short loc_49c180
cmp eax, 7
je short loc_49c180
cmp eax, 8
jne near ptr loc_49c25d
jmp short loc_49c180
loc_49c12e:
push ebp
push 01Fh
call near ptr _ZN6CStats10ModifyStatEtf
mov edx, dword ptr [ebx + unk_a986fc]
mov eax, dword ptr [esp + 018h]
mov eax, dword ptr [eax + edx*4 + 028h]
add esp, 8
test eax, eax
je short loc_49c15f
push 0
push eax
call near ptr _ZN9CShopping12GetItemIndexEj
add esp, 4
push eax
call near ptr sub_49bef0
add esp, 8
loc_49c15f:
mov ecx, dword ptr [ebx + unk_a986fc]
mov edx, dword ptr [ebx + unk_a986f8]
mov eax, dword ptr [esp + 01Ch]
push ecx
mov ecx, dword ptr [edi + 0480h]
mov ecx, dword ptr [ecx + 4]
push edx
push eax
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEjji
loc_49c180:
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
pop edi
pop esi
pop ebp
mov ecx, eax
pop ebx
add esp, 8
jmp near ptr _ZN7CWanted29ClearWantedLevelAndGoOnParoleEv
loc_49c198:
push ebp
push 01Eh
call near ptr _ZN6CStats10ModifyStatEtf
mov edx, dword ptr [ebx + unk_a986f8]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [edi + 0480h]
mov ecx, dword ptr [ecx + 4]
add esp, 8
push edx
push 0
push eax
call near ptr _ZN15CPedClothesDesc18SetTextureAndModelEjji
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_49c1c7:
push 0
push 0
push 0Eh
mov ecx, edi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_49c1dc:
push 03F800000h
push 0C8h
call near ptr _ZN6CStats10ModifyStatEtf
push ebp
push 014h
call near ptr _ZN6CStats10ModifyStatEtf
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_49c1fe:
push ebp
push 0Dh
call near ptr _ZN6CStats10ModifyStatEtf
mov esi, dword ptr [esp + 024h]
add esp, 8
cmp esi, 030h
jne short loc_49c23c
movzx edx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul edx, edx, 0190h
movzx eax, byte ptr [edx + unk_b7cee8]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fstp dword ptr [edi + 0548h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_49c23c:
mov ecx, dword ptr [ebx + unk_a986f8]
push 0
push ecx
push esi
mov ecx, edi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push esi
mov ecx, edi
call near ptr _ZN4CPed13GetWeaponSlotE11eWeaponType
push eax
mov ecx, edi
call near ptr _ZN4CPed16SetCurrentWeaponEi
loc_49c25d:
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_49c268:
dd offset loc_49c080
dd offset loc_49c09c
dd offset loc_49c25d
dd offset loc_49c0af
dd offset loc_49c12e
dd offset loc_49c198
dd offset loc_49c1c7
dd offset loc_49c1dc
dd offset loc_49c1fe
nop
nop
nop
nop
.text ends
end
