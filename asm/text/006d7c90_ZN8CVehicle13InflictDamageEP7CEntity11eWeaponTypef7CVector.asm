.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamageWeapon__ctor:near
extern CEventVehicleDamage__dtor:near
extern CVector__Magnitude:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlayerPed20SetWantedLevelNoDropEi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN14CDamageManager15SetEngineStatusEj:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats21GetPercentageProgressEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle20GetVehicleAppearanceEv:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __vt__CEventVehicleDamageWeapon:byte
extern _eh_handler_6d7c90:near
extern _max:near
extern _rand:near
extern fOne:byte
extern fZero:byte
extern sub_509760:near
extern sub_6d1280:near
extern sub_6d7bc0:near
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858b8c:byte
extern unk_858c84:byte
extern unk_858ee8:byte
extern unk_859f80:byte
extern unk_b7ced8:byte
extern unk_b7cee0:byte
public _ZN8CVehicle13InflictDamageEP7CEntity11eWeaponTypef7CVector
public loc_6d7d00
public loc_6d7d32
public loc_6d7d8f
public loc_6d7dba
public loc_6d7dd2
public loc_6d7dd9
public loc_6d7de0
public def_6D7DCB
public loc_6d7df2
public loc_6d7e11
public loc_6d7e2c
public loc_6d7e30
public loc_6d7e63
public loc_6d7e80
public loc_6d7e92
public loc_6d7fda
public loc_6d7fea
public loc_6d801c
public loc_6d804f
public loc_6d80a4
public loc_6d810a
public loc_6d8120
public loc_6d8178
public loc_6d8187
public loc_6d81f1
public loc_6d8220
public loc_6d8235
public loc_6d8239
public loc_6d8241
public loc_6d8272
public loc_6d827e
public loc_6d82a9
public jpt_6D7DCB
public loc_6d82d0
.text segment byte public use32 'CODE'
_ZN8CVehicle13InflictDamageEP7CEntity11eWeaponTypef7CVector:
push -1
push offset _eh_handler_6d7c90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 068h
push ebx
mov ebx, dword ptr [esp + 080h]
push esi
push edi
mov edi, dword ptr [esp + 084h]
lea eax, [esp + 0Fh]
push eax
push ebx
push edi
mov esi, ecx
mov byte ptr [esp + 01Bh], 0
call near ptr sub_6d1280
test al, al
db 0Fh,084h,0D5h,05h,00h,00h ; je 0x6d82a9
test byte ptr [esi + 036h], 0F8h
jne short loc_6d7d00
call near ptr _ZN6CStats21GetPercentageProgressEv
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 1
jne short loc_6d7d00
fld dword ptr [esp + 08Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 08Ch]
loc_6d7d00:
fld dword ptr [esp + 08Ch]
fcomp dword ptr ds:[unk_85862c]
fnstsw ax
test ah, 041h
jne short loc_6d7d8f
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
je short loc_6d7d32
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne short loc_6d7d8f
loc_6d7d32:
mov cl, byte ptr [esi + 036h]
and cl, 0F8h
cmp cl, 028h
je short loc_6d7d8f
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
add dword ptr [eax + unk_b7ced8], 2
fld dword ptr [eax + unk_b7cee0]
fadd dword ptr ds:[fOne]
fstp dword ptr [eax + unk_b7cee0]
call near ptr _rand
cdq
mov ecx, 014h
idiv ecx
push ecx
add edx, 5
mov dword ptr [esp + 088h], edx
fild dword ptr [esp + 088h]
fstp dword ptr [esp]
push 07Dh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_6d7d8f:
test edi, edi
push ebp
db 0Fh,084h,0FAh,00h,00h,00h ; je 0x6d7e92
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 3
db 0Fh,085h,0EBh,00h,00h,00h ; jne 0x6d7e92
mov eax, dword ptr [esi + 0590h]
test eax, eax
je short loc_6d7dba
cmp eax, 9
db 0Fh,085h,0D8h,00h,00h,00h ; jne 0x6d7e92
loc_6d7dba:
lea eax, [ebx - 016h]
xor ebp, ebp
cmp eax, 01Eh
db 077h,021h ; ja 0x6d7de5
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d82d0]
dd offset loc_6d82d0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d82c0]
dd offset jpt_6D7DCB
loc_6d7dd2:
mov ebp, 5
jmp short def_6D7DCB
loc_6d7dd9:
mov ebp, 040h
jmp short def_6D7DCB
loc_6d7de0:
mov ebp, 0Ah
def_6D7DCB:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6d7df2
xor ebp, ebp
loc_6d7df2:
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_6d7e11
cmp dword ptr [eax + 0594h], 9
jne short loc_6d7e11
cmp ebp, 1
jle short loc_6d7e2c
mov ebp, 1
jmp short loc_6d7e30
loc_6d7e11:
cmp word ptr [esi + 022h], 020Bh
jne short loc_6d7e2c
mov eax, dword ptr [esi + 0460h]
test eax, eax
je short loc_6d7e2c
cmp dword ptr [eax + 0598h], 6
je short loc_6d7e92
loc_6d7e2c:
test ebp, ebp
je short loc_6d7e92
loc_6d7e30:
mov al, byte ptr [esi + 042Bh]
test al, al
js short loc_6d7e92
call near ptr _rand
and eax, 07Fh
cmp eax, ebp
jge short loc_6d7e92
cmp dword ptr [esi + 0590h], 9
jne short loc_6d7e63
mov ecx, dword ptr [esp + 098h]
mov edx, dword ptr [esp + 094h]
push 0
push ecx
push edx
jmp short loc_6d7e80
loc_6d7e63:
mov ecx, esi
call near ptr _ZNK8CVehicle20GetVehicleAppearanceEv
cmp eax, 1
jne short loc_6d7e92
mov ecx, dword ptr [esp + 094h]
push eax
mov eax, dword ptr [esp + 09Ch]
push eax
push ecx
loc_6d7e80:
mov ebp, dword ptr [esi]
mov ecx, esi
call near ptr sub_6d7bc0
add al, 0Dh
push eax
call dword ptr [ebp + 0B0h]
loc_6d7e92:
test byte ptr [esi + 042Eh], 040h
je near ptr loc_6d7fda
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_6d7fda
test edi, edi
je near ptr loc_6d7fda
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 3
jne near ptr loc_6d7fda
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6d7fda
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 05Ch]
add ecx, 060h
mov edx, dword ptr [ecx]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [esp + 024h], eax
mov ecx, dword ptr [ecx + 8]
lea edx, [esp + 014h]
push edx
lea eax, [esp + 024h]
push eax
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
call near ptr sub_509760
add esp, 8
test al, al
je near ptr loc_6d7fda
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 020h]
push ecx
push eax
lea edx, [esp + 034h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 0A8h]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], eax
fsub dword ptr [esp + 028h]
fld dword ptr [esp + 0A4h]
mov dword ptr [esp + 024h], edx
fsub dword ptr [esp + 024h]
mov dword ptr [esp + 020h], ecx
fld dword ptr [esp + 0A0h]
add esp, 0Ch
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 094h]
mov ecx, dword ptr [esp + 094h]
mov dword ptr [esp + 020h], ecx
fstp dword ptr [esp + 098h]
mov edx, dword ptr [esp + 098h]
lea ecx, [esp + 020h]
fstp dword ptr [esp + 09Ch]
mov eax, dword ptr [esp + 09Ch]
mov dword ptr [esp + 024h], edx
mov dword ptr [esp + 028h], eax
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858c84]
fnstsw ax
test ah, 5
jp short loc_6d7fda
mov ecx, dword ptr [esi + 04C0h]
push 044898000h
push ecx
call near ptr _max
fstp dword ptr [esp + 098h]
add esp, 8
loc_6d7fda:
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
je short loc_6d7fea
cmp eax, 4
jne short loc_6d801c
loc_6d7fea:
mov al, byte ptr [esi + 042Ch]
test al, al
js short loc_6d801c
cmp ebx, 033h
je short loc_6d801c
cmp ebx, 010h
je short loc_6d801c
cmp ebx, 013h
je short loc_6d801c
cmp ebx, 014h
je short loc_6d801c
fld dword ptr [esp + 090h]
fmul dword ptr ds:[unk_858ee8]
fstp dword ptr [esp + 090h]
loc_6d801c:
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_6d827e
xor ebp, ebp
cmp edi, ebp
mov byte ptr [esi + 0508h], bl
je short loc_6d804f
lea eax, [esi + 050Ch]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6d804f:
fld dword ptr [esi + 04C0h]
fcomp dword ptr [esp + 090h]
fnstsw ax
test ah, 041h
jne near ptr loc_6d81f1
fld dword ptr [esi + 04C0h]
movzx eax, byte ptr [esi + 036h]
fsub dword ptr [esp + 090h]
mov edx, dword ptr [esi + 04C0h]
shr eax, 3
cmp eax, ebp
fstp dword ptr [esi + 04C0h]
mov dword ptr [esp + 088h], edx
je short loc_6d80a4
cmp eax, 1
jle near ptr loc_6d8187
cmp eax, 3
jg near ptr loc_6d8187
loc_6d80a4:
cmp edi, ebp
je near ptr loc_6d8187
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne near ptr loc_6d8187
cmp dword ptr [esi + 0460h], ebp
je short loc_6d810a
push ebx
push edi
push esi
lea ecx, [esp + 044h]
call near ptr CEventVehicleDamageWeapon__ctor
mov ecx, dword ptr [esi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push ebp
lea edx, [esp + 03Ch]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 088h], ebp
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 038h]
mov dword ptr [esp + 080h], 0FFFFFFFFh
mov dword ptr [esp + 038h], offset __vt__CEventVehicleDamageWeapon
call near ptr CEventVehicleDamage__dtor
loc_6d810a:
mov al, byte ptr [esi + 0488h]
xor ebx, ebx
test al, al
jbe short loc_6d8187
lea ebp, [esi + 0464h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_6d8120:
cmp dword ptr [ebp], 0
je short loc_6d8178
mov eax, dword ptr [esp + 08Ch]
push eax
push edi
push esi
lea ecx, [esp + 064h]
call near ptr CEventVehicleDamageWeapon__ctor
mov ecx, dword ptr [ebp]
mov eax, dword ptr [ecx + 047Ch]
push 0
lea edx, [esp + 05Ch]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 088h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 058h]
mov dword ptr [esp + 080h], 0FFFFFFFFh
mov dword ptr [esp + 058h], offset __vt__CEventVehicleDamageWeapon
call near ptr CEventVehicleDamage__dtor
loc_6d8178:
movzx eax, byte ptr [esi + 0488h]
inc ebx
add ebp, 4
cmp ebx, eax
jl short loc_6d8120
loc_6d8187:
fld dword ptr [esp + 088h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 1
jne near ptr loc_6d827e
fld dword ptr [esi + 04C0h]
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp near ptr loc_6d827e
mov eax, dword ptr [esi + 0590h]
test eax, eax
jne near ptr loc_6d827e
push 0E1h
lea ecx, [esi + 05A0h]
call near ptr _ZN14CDamageManager15SetEngineStatusEj
test edi, edi
lea eax, [esi + 0928h]
mov dword ptr [eax], edi
je near ptr loc_6d827e
push eax
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
jmp near ptr loc_6d827e
loc_6d81f1:
push -1
mov dword ptr [esi + 04C0h], ebp
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_6d8241
mov eax, dword ptr [esi + 0594h]
cmp eax, 3
jne short loc_6d8220
mov cl, byte ptr [esi + 042Ch]
test cl, cl
js short loc_6d8220
push edi
push esi
push 0Ch
jmp short loc_6d8239
loc_6d8220:
cmp eax, 4
jne short loc_6d8235
mov al, byte ptr [esi + 042Ch]
test al, al
js short loc_6d8235
push edi
push esi
push 010h
jmp short loc_6d8239
loc_6d8235:
push edi
push esi
push 014h
loc_6d8239:
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
add esp, 0Ch
loc_6d8241:
cmp ebx, 033h
jne short loc_6d8272
call near ptr _rand
and eax, 07FFh
add eax, 03E8h
cmp edi, ebp
mov word ptr [esi + 04DEh], ax
lea eax, [esi + 04E0h]
mov dword ptr [eax], edi
je short loc_6d827e
push eax
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
jmp short loc_6d827e
loc_6d8272:
mov edx, dword ptr [esi]
push ebp
push edi
mov ecx, esi
call dword ptr [edx + 0A4h]
loc_6d827e:
test byte ptr [esi + 0428h], 1
pop ebp
je short loc_6d82a9
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_6d82a9
push 1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr _ZN10CPlayerPed20SetWantedLevelNoDropEi
loc_6d82a9:
mov ecx, dword ptr [esp + 074h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 074h
ret 018h
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_6D7DCB:
dd offset loc_6d7dd2
dd offset loc_6d7dd9
dd offset loc_6d7de0
dd offset def_6D7DCB
loc_6d82d0:
db 00h,00h,01h,00h,03h,03h,00h,00h,02h,02h,00h,03h,03h,03h,03h,03h
db 03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,00h,090h
.text ends
end
