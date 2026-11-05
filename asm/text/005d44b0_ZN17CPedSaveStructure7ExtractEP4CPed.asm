.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN4CPed16SetCurrentWeaponEi:near
public _ZN17CPedSaveStructure7ExtractEP4CPed
public loc_5d44d8
public loc_5d44e1
public loc_5d4540
public loc_5d456b
public loc_5d4592
public loc_5d45a8
public loc_5d45f9
public loc_5d460b
.text segment byte public use32 'CODE'
_ZN17CPedSaveStructure7ExtractEP4CPed:
push ebx
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, ecx
fld dword ptr [ebx + 8]
fld dword ptr [ebx + 4]
fld dword ptr [ebx]
je short loc_5d44d8
fstp dword ptr [eax + 030h]
mov eax, dword ptr [edi + 014h]
fstp dword ptr [eax + 034h]
mov ecx, dword ptr [edi + 014h]
fstp dword ptr [ecx + 038h]
jmp short loc_5d44e1
loc_5d44d8:
fstp dword ptr [edi + 4]
fstp dword ptr [edi + 8]
fstp dword ptr [edi + 0Ch]
loc_5d44e1:
mov edx, dword ptr [ebx + 0Ch]
mov dword ptr [edi + 0540h], edx
mov eax, dword ptr [ebx + 010h]
mov dword ptr [edi + 0548h], eax
mov cl, byte ptr [ebx + 0181h]
mov byte ptr [edi + 0718h], cl
xor edx, edx
mov dl, byte ptr [ebx + 0180h]
push ebp
push esi
mov ecx, edi
push edx
call near ptr _ZN4CPed16SetCharCreatedByEh
mov al, byte ptr [ebx + 0188h]
mov byte ptr [edi + 072Dh], al
mov cl, byte ptr [ebx + 0189h]
mov byte ptr [edi + 072Eh], cl
lea ebp, [edi + 05A8h]
lea esi, [ebx + 014h]
mov dword ptr [esp + 014h], 0Dh
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5d4540:
mov eax, dword ptr [esi]
test eax, eax
je short loc_5d45a8
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 0Ch]
add esp, 8
cmp eax, -1
je short loc_5d456b
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 0Ch
loc_5d456b:
mov edx, dword ptr [esi]
push 1
push edx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov eax, dword ptr [eax + 010h]
add esp, 8
cmp eax, -1
je short loc_5d4592
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 0Ch
loc_5d4592:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [esi]
push 0
push eax
push ecx
mov ecx, edi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov edx, dword ptr [esi + 8]
mov dword ptr [ebp], edx
loc_5d45a8:
mov eax, dword ptr [esp + 014h]
add esi, 01Ch
add ebp, 01Ch
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_5d4540
movsx eax, byte ptr [ebx + 0181h]
push eax
mov ecx, edi
call near ptr _ZN4CPed16SetCurrentWeaponEi
mov cl, byte ptr [ebx + 0182h]
mov byte ptr [edi + 02Fh], cl
mov ebx, dword ptr [ebx + 0184h]
cmp ebx, -1
pop esi
pop ebp
je short loc_5d460b
mov eax, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov edx, dword ptr [eax + 4]
cmp byte ptr [ebx + edx*1], 0
jns short loc_5d45f9
xor ebx, ebx
mov dword ptr [edi + 078Ch], ebx
pop edi
pop ebx
ret 4
loc_5d45f9:
mov ecx, dword ptr [eax]
imul ebx, ebx, 03Ch
add ebx, ecx
mov dword ptr [edi + 078Ch], ebx
pop edi
pop ebx
ret 4
loc_5d460b:
mov dword ptr [edi + 078Ch], 0
pop edi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
