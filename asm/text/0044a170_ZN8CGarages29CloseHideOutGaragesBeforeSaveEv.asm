.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CGarage__RemoveCarsBlockingDoorNotInside:near
extern _ZN7CGarage32StoreAndRemoveCarsForThisHideOutEP10CStoredCari:near
extern _ZN8CGarages16aCarsInSafeHouseE:byte
extern _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi:near
extern unk_96c094:byte
extern unk_96eac4:byte
public _ZN8CGarages29CloseHideOutGaragesBeforeSaveEv
public loc_44a180
public loc_44a1c6
public loc_44a1f9
.text segment byte public use32 'CODE'
_ZN8CGarages29CloseHideOutGaragesBeforeSaveEv:
push ebx
push esi
push edi
mov edi, offset unk_96c094
xor ebx, ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_44a180:
mov al, byte ptr [edi]
cmp al, 010h
je short loc_44a1c6
cmp al, 011h
je short loc_44a1c6
cmp al, 012h
je short loc_44a1c6
cmp al, 018h
je short loc_44a1c6
cmp al, 019h
je short loc_44a1c6
cmp al, 01Ah
je short loc_44a1c6
cmp al, 01Bh
je short loc_44a1c6
cmp al, 01Ch
je short loc_44a1c6
cmp al, 01Dh
je short loc_44a1c6
cmp al, 01Eh
je short loc_44a1c6
cmp al, 01Fh
je short loc_44a1c6
cmp al, 020h
je short loc_44a1c6
cmp al, 027h
je short loc_44a1c6
cmp al, 028h
je short loc_44a1c6
cmp al, 029h
je short loc_44a1c6
cmp al, 02Ah
je short loc_44a1c6
cmp al, 02Dh
jne short loc_44a1f9
loc_44a1c6:
cmp byte ptr [edi + 1], bl
je short loc_44a1f9
movzx eax, al
push 4
push eax
mov byte ptr [edi + 1], bl
lea esi, [edi - 04Ch]
call near ptr _ZN8CGarages31FindSafeHouseIndexForGarageTypeEi
shl eax, 8
add esp, 4
add eax, offset _ZN8CGarages16aCarsInSafeHouseE
push eax
mov ecx, esi
call near ptr _ZN7CGarage32StoreAndRemoveCarsForThisHideOutEP10CStoredCari
mov ecx, esi
call near ptr CGarage__RemoveCarsBlockingDoorNotInside
mov dword ptr [edi - 014h], ebx
loc_44a1f9:
add edi, 0D8h
cmp edi, offset unk_96eac4
jl near ptr loc_44a180
pop edi
pop esi
pop ebx
ret
db 090h
.text ends
end
