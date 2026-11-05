.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventVehicleDamage__ctor:near
extern CEventVehicleDamage__dtor:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij:near
extern _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi:near
extern _ZN4Fx_c14AddPunchImpactER7CVectorS1_i:near
extern _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff:near
extern _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern __vt__CEventVehicleDamageWeapon:byte
extern _eh_handler_61d0b0:near
extern g_fx:byte
extern sub_61c740:near
extern unk_858c58:byte
extern unk_86d6ac:byte
extern unk_c16f0c:byte
public _ZN16CTaskSimpleFight11FightHitCarEP4CPedP8CVehicleR7CVectorS5_sh
public loc_61d1ec
public loc_61d22a
public loc_61d291
public loc_61d2c0
public loc_61d313
public loc_61d342
public loc_61d370
public loc_61d394
.text segment byte public use32 'CODE'
_ZN16CTaskSimpleFight11FightHitCarEP4CPedP8CVehicleR7CVectorS5_sh:
push -1
push offset _eh_handler_61d0b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 060h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 080h]
mov eax, dword ptr [esi + 04C0h]
push edi
mov edi, dword ptr [esp + 080h]
mov ebp, ecx
push edi
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 018h], eax
call near ptr sub_61c740
fstp dword ptr [esp + 084h]
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + edi*1 + 05A0h]
cmp eax, 9
mov dword ptr [esp + 080h], eax
jne near ptr loc_61d1ec
mov edx, dword ptr [edi + 018h]
push edx
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ebx, eax
push 018h
push ebx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov ebp, eax
push ebx
shl ebp, 6
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov ebx, dword ptr [esp + 098h]
add esp, 010h
add ebp, eax
push 03F800000h
push 03E99999Ah
add ebp, 020h
mov eax, dword ptr [ebp]
mov dword ptr [esp + 02Ch], eax
mov ecx, dword ptr [ebp + 4]
push 1
sub esp, 0Ch
mov dword ptr [esp + 040h], ecx
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [esp + 030h]
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 038h]
mov dword ptr [esp + 044h], edx
mov edx, dword ptr [esp + 034h]
push 020h
mov dword ptr [eax + 4], edx
push 040A00000h
lea edx, [esp + 044h]
push edx
mov dword ptr [eax + 8], ecx
push ebx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c9AddSparksER7CVectorS1_fiS0_hff
mov ecx, dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 090h]
mov eax, dword ptr [esi]
push 9
push ecx
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [ecx + 4]
push ebx
fmul dword ptr [esp + 090h]
push edi
push edx
fmul dword ptr ds:[unk_86d6ac]
push ecx
mov ecx, esi
fstp dword ptr [esp]
call dword ptr [eax + 0E0h]
mov ebp, dword ptr [esp + 010h]
jmp short loc_61d22a
loc_61d1ec:
mov ecx, dword ptr [esp + 088h]
mov edx, dword ptr [esi]
push eax
mov eax, dword ptr [esp + 090h]
push eax
mov eax, dword ptr [esp + 098h]
push ecx
mov ecx, dword ptr [esi + 0384h]
fld dword ptr [ecx + 4]
push edi
fmul dword ptr [esp + 094h]
push eax
push ecx
fmul dword ptr ds:[unk_858c58]
mov ecx, esi
fstp dword ptr [esp]
call dword ptr [edx + 0E0h]
loc_61d22a:
push edi
push esi
push 015h
call near ptr _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
mov eax, dword ptr [esi + 0460h]
add esp, 0Ch
test eax, eax
mov ebx, offset __vt__CEventVehicleDamageWeapon
je short loc_61d291
push 5
push edi
push esi
lea ecx, [esp + 03Ch]
call near ptr CEventVehicleDamage__ctor
mov dword ptr [esp + 030h], ebx
mov edx, dword ptr [esi + 0460h]
mov eax, dword ptr [edx + 047Ch]
push 0
lea ecx, [esp + 034h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 080h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 030h]
mov dword ptr [esp + 078h], 0FFFFFFFFh
mov dword ptr [esp + 030h], ebx
call near ptr CEventVehicleDamage__dtor
loc_61d291:
mov al, byte ptr [esi + 0488h]
test al, al
mov dword ptr [esp + 084h], 0
jbe near ptr loc_61d342
lea edx, [esi + 0464h]
mov dword ptr [esp + 090h], edx
jmp short loc_61d2c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_61d2c0:
mov eax, dword ptr [esp + 090h]
mov ebp, dword ptr [eax]
test ebp, ebp
je short loc_61d313
push 5
push edi
push esi
lea ecx, [esp + 05Ch]
call near ptr CEventVehicleDamage__ctor
mov dword ptr [esp + 050h], ebx
mov eax, dword ptr [ebp + 047Ch]
push 0
lea ecx, [esp + 054h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 080h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 050h]
mov dword ptr [esp + 078h], 0FFFFFFFFh
mov dword ptr [esp + 050h], ebx
call near ptr CEventVehicleDamage__dtor
loc_61d313:
mov edx, dword ptr [esp + 090h]
mov eax, dword ptr [esp + 084h]
add edx, 4
mov dword ptr [esp + 090h], edx
movzx edx, byte ptr [esi + 0488h]
inc eax
cmp eax, edx
mov dword ptr [esp + 084h], eax
jl short loc_61d2c0
mov ebp, dword ptr [esp + 010h]
loc_61d342:
fld dword ptr [esi + 04C0h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 5
jp short loc_61d370
mov al, byte ptr [esp + 080h]
mov byte ptr [esi + 0508h], al
lea eax, [esi + 050Ch]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_61d370:
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
cmp dword ptr [ecx + edi*1 + 05A0h], 9
jne short loc_61d394
push 09Bh
lea ecx, [edi + 0394h]
call near ptr _ZN23CAEPedWeaponAudioEntity13AddAudioEventEi
loc_61d394:
movsx eax, byte ptr [ebp + 024h]
mov edx, dword ptr [esp + 094h]
imul eax, eax, 022h
movsx ecx, byte ptr [ebp + 025h]
push 0
push 0
push edx
push esi
push 03F800000h
add eax, ecx
mov edx, dword ptr [eax*4 + unk_c16f0c]
push 0
push edx
lea ecx, [edi + 0138h]
call near ptr _ZN17CAEPedAudioEntity13AddAudioEventEiffP9CPhysicalhij
mov eax, dword ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 088h]
push 4
push eax
push ecx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c14AddPunchImpactER7CVectorS1_i
mov ecx, dword ptr [esp + 070h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 06Ch
ret 018h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
