.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z:near
extern ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:near
extern _Z13FindPlayerPedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN4CPed10GiveWeaponE11eWeaponTypejb:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CCopPed10SetPartnerEPS_:near
extern _ZN7CCopPed17AddCriminalToKillEP4CPed:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZTV25CEventAcquaintancePedHate:byte
extern _eh_handler_68dc60:near
extern _rand:near
extern copsChaseCriminals:byte
extern fZero:byte
extern g_InterestingEvents:byte
extern random:near
extern unk_85862c:byte
public _ZN24CTaskComplexKillCriminal18CreateFirstSubTaskEP4CPed
public loc_68dcae
public loc_68dcb0
public loc_68dd01
public loc_68dd20
public loc_68dd3d
public loc_68dd55
public loc_68ddb8
public loc_68ddde
public loc_68de38
public loc_68de46
public loc_68de60
public loc_68de6a
public loc_68de6c
public loc_68de81
public loc_68de87
public loc_68def3
public loc_68df1c
public loc_68df75
public loc_68dfcd
public loc_68dfec
public loc_68e01e
public loc_68e020
public loc_68e02a
public loc_68e036
public loc_68e084
public loc_68e11d
public loc_68e17d
public loc_68e1c1
public loc_68e1d9
public loc_68e214
public loc_68e225
public loc_68e240
public loc_68e256
public loc_68e273
public loc_68e290
public loc_68e297
public loc_68e2af
public loc_68e2c7
public loc_68e2c9
public loc_68e2da
public loc_68e2de
public loc_68e320
public loc_68e382
public loc_68e3b4
public loc_68e3d9
public loc_68e403
public loc_68e471
public loc_68e4bf
public loc_68e4db
.text segment byte public use32 'CODE'
_ZN24CTaskComplexKillCriminal18CreateFirstSubTaskEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_68dc60
push eax
mov dword ptr fs:[0], esp
sub esp, 038h
push ebx
push ebp
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
push edi
je near ptr loc_68de6a
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_68de6a
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_68dcae
mov eax, dword ptr [eax]
jmp short loc_68dcb0
loc_68dcae:
xor eax, eax
loc_68dcb0:
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
jne near ptr loc_68de6a
mov al, byte ptr ds:[copsChaseCriminals]
test al, al
je near ptr loc_68de6a
mov ebx, dword ptr [esp + 058h]
mov eax, dword ptr [ebx + 0598h]
cmp eax, 6
jne near ptr loc_68de6a
mov eax, dword ptr [esi + 0Ch]
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je short loc_68dd55
mov eax, dword ptr [eax + 0460h]
test eax, eax
je short loc_68dd01
mov ecx, eax
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_68de6a
loc_68dd01:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
mov al, byte ptr [edx + 0488h]
xor ebp, ebp
test al, al
jbe short loc_68dd55
mov edi, 0464h
jmp short loc_68dd20
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_68dd20:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
mov ecx, dword ptr [edi + ecx*1]
test ecx, ecx
je short loc_68dd3d
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_68de6a
loc_68dd3d:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 058Ch]
movzx ecx, byte ptr [eax + 0488h]
inc ebp
add edi, 4
cmp ebp, ecx
jl short loc_68dd20
loc_68dd55:
lea ebp, [esi + 010h]
push ebp
mov ecx, ebx
mov dword ptr [ebp], ebx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov al, byte ptr [esi + 018h]
test al, al
mov edi, 0100h
je short loc_68ddb8
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0478h]
test ch, 8
jne short loc_68ddb8
test dword ptr [eax + 046Ch], edi
je near ptr loc_68de60
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je near ptr loc_68de60
test byte ptr [ecx + 042Eh], 8
je near ptr loc_68de60
push 3
push 0
call near ptr random
add esp, 8
test eax, eax
jne near ptr loc_68de6a
loc_68ddb8:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ebp]
push eax
call near ptr _ZN7CCopPed17AddCriminalToKillEP4CPed
mov eax, dword ptr [esi + 0Ch]
test dword ptr [eax + 046Ch], edi
je short loc_68ddde
mov eax, dword ptr [eax + 047Ch]
push 6
mov ecx, eax
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
loc_68ddde:
mov ecx, dword ptr [ebp]
test dword ptr [ecx + 046Ch], edi
je near ptr loc_68e273
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
je near ptr loc_68e273
mov eax, dword ptr [eax + 0460h]
cmp eax, ebx
jne near ptr loc_68def3
mov byte ptr [ecx + 07C0h], 1
mov ecx, dword ptr [ebp]
mov eax, dword ptr [ecx + 07A8h]
test eax, eax
jne short loc_68de87
mov eax, dword ptr [ecx + 058Ch]
xor edx, edx
cmp byte ptr [eax + 0488h], dl
jbe short loc_68de87
lea edi, [eax + 0464h]
mov ebp, 6
loc_68de38:
mov eax, dword ptr [edi]
test eax, eax
je short loc_68de46
cmp dword ptr [eax + 0598h], ebp
je short loc_68de81
loc_68de46:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 058Ch]
movzx eax, byte ptr [eax + 0488h]
inc edx
add edi, 4
cmp edx, eax
jl short loc_68de38
jmp short loc_68de87
loc_68de60:
xor edx, edx
mov dx, word ptr [eax + 022h]
mov dword ptr [esp + 058h], edx
loc_68de6a:
xor eax, eax
loc_68de6c:
mov ecx, dword ptr [esp + 048h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 044h
ret 4
loc_68de81:
push eax
call near ptr _ZN7CCopPed10SetPartnerEPS_
loc_68de87:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 07A8h]
test eax, eax
lea ebp, [esi + 010h]
je near ptr loc_68e036
mov edx, dword ptr [esi + 0Ch]
push edx
lea ecx, [esp + 01Ch]
call near ptr ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z
mov eax, dword ptr [ebp]
mov word ptr [esp + 026h], 0451h
mov eax, dword ptr [eax + 07A8h]
mov eax, dword ptr [eax + 047Ch]
push 0
lea ecx, [esp + 01Ch]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 058h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 018h]
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov dword ptr [esp + 018h], offset _ZTV25CEventAcquaintancePedHate
call near ptr _ZN21CEventAcquaintancePedD2Ev
jmp near ptr loc_68e036
loc_68def3:
test eax, eax
je short loc_68df1c
cmp dword ptr [eax + 0598h], 6
jne short loc_68df1c
push eax
call near ptr _ZN7CCopPed10SetPartnerEPS_
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx + 058Ch]
mov eax, dword ptr [eax + 0460h]
mov byte ptr [eax + 07C0h], 1
loc_68df1c:
mov ecx, dword ptr [ebp]
mov eax, dword ptr [ecx + 07A8h]
test eax, eax
je near ptr loc_68dfcd
mov cl, byte ptr [eax + 07C0h]
test cl, cl
je near ptr loc_68e036
mov eax, dword ptr [eax + 047Ch]
push 0451h
mov ecx, eax
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_68df75
mov eax, dword ptr [eax + 0Ch]
cmp eax, dword ptr [esi + 0Ch]
jne short loc_68df75
mov eax, dword ptr [ebp]
mov byte ptr [eax + 07C0h], 0
mov eax, dword ptr [ebp]
or dword ptr [eax + 046Ch], 020000000h
jmp near ptr loc_68e036
loc_68df75:
mov ecx, dword ptr [esi + 0Ch]
push ecx
lea ecx, [esp + 01Ch]
call near ptr ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z
mov edx, dword ptr [ebp]
mov word ptr [esp + 026h], 0451h
mov eax, dword ptr [edx + 07A8h]
mov eax, dword ptr [eax + 047Ch]
push 0
lea ecx, [esp + 01Ch]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 058h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 018h]
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov dword ptr [esp + 018h], offset _ZTV25CEventAcquaintancePedHate
call near ptr _ZN21CEventAcquaintancePedD2Ev
jmp near ptr loc_68de6a
loc_68dfcd:
mov byte ptr [ecx + 07C0h], 1
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_68dfec
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C0h
jne short loc_68dfec
mov edi, dword ptr [esi + 8]
jmp short loc_68e02a
loc_68dfec:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 050h], 0Ah
je short loc_68e01e
mov ecx, dword ptr [ebx + 058Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_68e020
loc_68e01e:
xor eax, eax
loc_68e020:
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov edi, eax
loc_68e02a:
test edi, edi
mov dword ptr [esp + 010h], edi
jne near ptr loc_68e2de
loc_68e036:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_68e225
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je near ptr loc_68e225
mov edx, dword ptr [ebp]
mov al, byte ptr [edx + 07C0h]
test al, al
mov ecx, dword ptr [esi + 8]
je near ptr loc_68e1c1
xor edi, edi
test ecx, ecx
je short loc_68e084
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02D4h
jne short loc_68e084
mov edi, dword ptr [esi + 8]
jmp near ptr loc_68e2da
loc_68e084:
mov ecx, dword ptr [ebx + 058Ch]
test ecx, ecx
je near ptr loc_68e2da
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je near ptr loc_68e17d
mov edx, dword ptr [eax + 058Ch]
test edx, edx
je near ptr loc_68e17d
cmp dword ptr [ecx + 0590h], 9
push 02Ch
jne short loc_68e11d
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 050h], 0Bh
je near ptr loc_68e214
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
movzx ecx, byte ptr [edx + 03D0h]
mov dword ptr [esp + 010h], ecx
push ecx
fild dword ptr [esp + 014h]
mov ecx, eax
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
push 2
push 035h
push edx
mov edx, dword ptr [ebx + 058Ch]
push edx
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov edi, eax
jmp near ptr loc_68e2da
loc_68e11d:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 050h], 0Ch
je near ptr loc_68e214
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
movzx ecx, byte ptr [edx + 03D0h]
mov dword ptr [esp + 010h], ecx
push ecx
fild dword ptr [esp + 014h]
mov ecx, eax
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
push 2
push 012h
push edx
mov edx, dword ptr [ebx + 058Ch]
push edx
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov edi, eax
jmp near ptr loc_68e2da
loc_68e17d:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 050h], 0Dh
je short loc_68e214
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ebx + 058Ch]
push 041A00000h
push 2
push 037h
push ecx
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov edi, eax
jmp near ptr loc_68e2da
loc_68e1c1:
test ecx, ecx
je short loc_68e1d9
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02C5h
jne short loc_68e1d9
mov edi, dword ptr [esi + 8]
jmp near ptr loc_68e2da
loc_68e1d9:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 050h], 01Ah
je short loc_68e214
mov ecx, dword ptr [ebx + 058Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov edi, eax
jmp near ptr loc_68e2da
loc_68e214:
xor eax, eax
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov edi, eax
jmp near ptr loc_68e2da
loc_68e225:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_68e240
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 03E8h
jne short loc_68e240
mov edi, dword ptr [esi + 8]
jmp near ptr loc_68e2da
loc_68e240:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 050h], 020h
loc_68e256:
test eax, eax
je short loc_68e2c7
mov ecx, dword ptr [esi + 0Ch]
push 1
push 0
push 0
push 0
push -1
push ecx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
mov edi, eax
jmp short loc_68e2c9
loc_68e273:
mov eax, dword ptr [ecx + 07A8h]
test eax, eax
je short loc_68e290
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_68e297
loc_68e290:
mov byte ptr [ecx + 07C0h], 1
loc_68e297:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_68e2af
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 03E8h
jne short loc_68e2af
mov edi, dword ptr [esi + 8]
jmp short loc_68e2da
loc_68e2af:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 050h], 029h
jmp short loc_68e256
loc_68e2c7:
xor edi, edi
loc_68e2c9:
mov ecx, ebx
push 016h
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
loc_68e2da:
mov dword ptr [esp + 010h], edi
loc_68e2de:
mov eax, dword ptr [ebx + 058Ch]
test eax, eax
je short loc_68e320
mov edx, dword ptr [ebp]
mov cl, byte ptr [edx + 07C0h]
test cl, cl
je short loc_68e320
mov al, byte ptr [eax + 03B9h]
mov byte ptr [esi + 01Bh], al
mov ecx, dword ptr [ebx + 058Ch]
mov dl, byte ptr [ecx + 03BAh]
mov byte ptr [esi + 01Ch], dl
mov eax, dword ptr [ebx + 058Ch]
mov cl, byte ptr [eax + 03D0h]
mov byte ptr [esi + 01Dh], cl
mov byte ptr [esi + 01Eh], 1
loc_68e320:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 058Ch]
test eax, eax
je near ptr loc_68e403
test byte ptr [eax + 042Eh], 8
je near ptr loc_68e471
mov dl, byte ptr [eax + 0484h]
test dl, dl
jbe near ptr loc_68e3d9
push 1
push 03E8h
push 016h
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov ecx, dword ptr [esi + 0Ch]
push 016h
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 058Ch]
mov cl, byte ptr [eax + 0488h]
xor ebp, ebp
test cl, cl
jbe near ptr loc_68e471
mov ebx, 0464h
loc_68e382:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
mov edi, dword ptr [ebx + edx*1]
test edi, edi
je short loc_68e3b4
push 1
push 03E8h
push 016h
mov ecx, edi
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
push 016h
mov ecx, edi
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
mov ecx, dword ptr [esi + 010h]
push edi
call near ptr _ZN7CCopPed17AddCriminalToKillEP4CPed
loc_68e3b4:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
movzx edx, byte ptr [ecx + 0488h]
inc ebp
add ebx, 4
cmp ebp, edx
jl short loc_68e382
mov ebx, dword ptr [esp + 058h]
mov edi, dword ptr [esp + 010h]
jmp near ptr loc_68e471
loc_68e3d9:
call near ptr _rand
test al, 1
je near ptr loc_68e471
mov ecx, dword ptr [esi + 0Ch]
push 1
push 03E8h
push 016h
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov ecx, dword ptr [esi + 0Ch]
push 016h
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
jmp short loc_68e471
loc_68e403:
call near ptr _rand
test al, 1
je short loc_68e471
mov ecx, dword ptr [esi + 0Ch]
push 1
push 03E8h
push 016h
call near ptr _ZN4CPed10GiveWeaponE11eWeaponTypejb
mov ecx, dword ptr [esi + 0Ch]
push 016h
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
push ebx
lea ecx, [esp + 034h]
call near ptr ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z
mov eax, dword ptr [esi + 0Ch]
mov word ptr [esp + 03Eh], 03E8h
mov eax, dword ptr [eax + 047Ch]
push 0
lea ecx, [esp + 034h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 058h], 02Fh
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 030h]
mov dword ptr [esp + 050h], 0FFFFFFFFh
mov dword ptr [esp + 030h], offset _ZTV25CEventAcquaintancePedHate
call near ptr _ZN21CEventAcquaintancePedD2Ev
loc_68e471:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov esi, dword ptr [ebx + 0470h]
mov eax, dword ptr [ebx + 058Ch]
mov ecx, 040h
add edx, 0493E0h
or esi, ecx
test eax, eax
mov dword ptr [ebx + 054Ch], edx
mov dword ptr [ebx + 0470h], esi
mov dword ptr [ebx + 0790h], 03E99999Ah
je short loc_68e4bf
mov word ptr [eax + 04A6h], 0FFh
mov eax, dword ptr [ebx + 058Ch]
or byte ptr [eax + 042Ch], cl
loc_68e4bf:
mov eax, dword ptr [ebx + 058Ch]
test eax, eax
je short loc_68e4db
mov ecx, dword ptr [ebx + 046Ch]
test ch, 1
je short loc_68e4db
or byte ptr [eax + 042Dh], 080h
loc_68e4db:
push ebx
push 019h
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
mov eax, edi
jmp near ptr loc_68de6c
db 090h
.text ends
end
