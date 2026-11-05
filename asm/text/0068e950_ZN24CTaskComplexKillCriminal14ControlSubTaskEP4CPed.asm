.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z:near
extern ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:near
extern CTask_86EAAC__constructor:near
extern CTask_86EADC__constructor:near
extern CVector__Magnitude:near
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed26SetPedDefaultDecisionMakerEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCopPed10SetPartnerEPS_:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed:near
extern _ZTV25CEventAcquaintancePedHate:byte
extern __ftol2:near
extern _eh_handler_68e950:near
extern copsChaseCriminals:byte
extern fZero:byte
extern sub_4b8cc0:near
extern sub_68c3c0:near
extern sub_68c6e0:near
extern unk_85862c:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858c80:byte
extern unk_858cc4:byte
extern unk_8599d0:byte
extern unk_8599d4:byte
extern unk_859f80:byte
extern unk_85a6e8:byte
extern unk_85a6f0:byte
extern unk_85a700:byte
extern unk_863204:byte
public _ZN24CTaskComplexKillCriminal14ControlSubTaskEP4CPed
public loc_68e9b0
public loc_68e9c4
public loc_68e9dc
public loc_68e9de
public loc_68ea11
public loc_68ea26
public loc_68ea64
public loc_68ea8f
public loc_68eb01
public loc_68eb36
public loc_68eb4f
public loc_68eb5e
public loc_68eb61
public loc_68eba7
public loc_68ebb4
public loc_68ebcd
public loc_68ec0e
public loc_68ec7f
public loc_68ec8c
public loc_68ecfb
public loc_68ed10
public loc_68ed13
public loc_68ed77
public loc_68ed83
public loc_68eda9
public loc_68edb5
public loc_68edb8
public loc_68ee19
public loc_68ee25
public loc_68ee28
public loc_68ee6a
public loc_68eebc
public loc_68eed1
public loc_68eed4
public loc_68ef30
public loc_68ef4a
public loc_68ef56
public loc_68ef8b
public loc_68efad
public loc_68f00c
public loc_68f030
public loc_68f06b
public loc_68f08b
public loc_68f0a9
public loc_68f0d0
public loc_68f0dc
public loc_68f0df
public loc_68f135
public loc_68f137
public loc_68f15b
public loc_68f174
public loc_68f182
public loc_68f1a0
public loc_68f1b1
public loc_68f1d7
public loc_68f1e3
public loc_68f1e6
public loc_68f229
public loc_68f23b
public loc_68f23e
public loc_68f277
public loc_68f299
public loc_68f2a1
public loc_68f2db
public loc_68f2ee
public loc_68f2fd
public loc_68f300
public loc_68f343
public loc_68f35e
public loc_68f40e
public loc_68f476
public loc_68f4a7
public loc_68f4fe
public loc_68f506
public loc_68f534
public loc_68f53c
public loc_68f57f
public loc_68f591
public loc_68f594
public loc_68f5f0
public loc_68f650
public loc_68f652
public loc_68f66d
public loc_68f691
public loc_68f6d0
public loc_68f6ff
public loc_68f732
public loc_68f769
public loc_68f7a0
public loc_68f7db
public loc_68f86c
public loc_68f8c0
public loc_68f8c9
public loc_68f905
public loc_68f92c
public loc_68f935
public loc_68f969
public loc_68f99a
public loc_68f99c
public def_68F6F8
public loc_68f9b3
public loc_68f9b7
public jpt_68F6F8
public loc_68f9e0
.text segment byte public use32 'CODE'
_ZN24CTaskComplexKillCriminal14ControlSubTaskEP4CPed:
push -1
push offset _eh_handler_68e950
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 03Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 4], 0C8h
mov dword ptr [esp + 0Ch], eax
je short loc_68e9c4
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_68e9b0
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 0598h]
cmp eax, 6
je short loc_68e9b0
cmp eax, 012h
je short loc_68e9b0
cmp eax, 013h
je short loc_68e9b0
cmp eax, 018h
jge short loc_68e9b0
cmp byte ptr [ecx + 0484h], 2
jne short loc_68e9c4
loc_68e9b0:
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr fs:[0], ecx
add esp, 048h
ret 4
loc_68e9c4:
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_68e9dc
mov eax, dword ptr [eax]
jmp short loc_68e9de
loc_68e9dc:
xor eax, eax
loc_68e9de:
mov eax, dword ptr [eax + 02Ch]
test eax, eax
push ebp
mov ebp, dword ptr [esp + 054h]
je short loc_68ea26
push ebp
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZNK7CWanted17CanCopJoinPursuitEP7CCopPed
test al, al
je short loc_68ea26
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push ebp
call dword ptr [edx + 018h]
test al, al
je short loc_68ea26
loc_68ea11:
pop ebp
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr fs:[0], ecx
add esp, 048h
ret 4
loc_68ea26:
mov al, byte ptr ds:[copsChaseCriminals]
test al, al
je short loc_68ea11
mov ecx, dword ptr [esi + 010h]
mov al, byte ptr [ecx + 07C0h]
test al, al
push ebx
push edi
mov edi, dword ptr [ecx + 07A8h]
mov dword ptr [esp + 05Ch], edi
mov ebx, 0100h
jne short loc_68ea8f
test edi, edi
je short loc_68ea64
fld dword ptr [edi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_68ea8f
loc_68ea64:
mov byte ptr [ecx + 07C0h], 1
mov ecx, dword ptr [esi + 010h]
push 0
call near ptr _ZN7CCopPed10SetPartnerEPS_
test dword ptr [ebp + 046Ch], ebx
je short loc_68ea8f
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
je short loc_68ea8f
mov dword ptr [esp + 010h], 02C0h
loc_68ea8f:
fld dword ptr [ebp + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_68f534
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_68f476
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_68f476
mov eax, dword ptr [esi + 010h]
mov cl, byte ptr [eax + 07C0h]
test cl, cl
jne near ptr loc_68ebb4
test dword ptr [edi + 046Ch], ebx
mov dword ptr [esp + 010h], 03E8h
jne short loc_68eb01
mov ecx, dword ptr [edi + 047Ch]
push 02BDh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je near ptr loc_68f2a1
loc_68eb01:
mov ecx, dword ptr [ebp + 058Ch]
test ecx, ecx
je near ptr loc_68f2a1
mov al, byte ptr [esi + 01Ah]
test al, al
jne near ptr loc_68f2a1
mov edx, dword ptr [ebp + 046Ch]
mov eax, 0100h
db 085h,0D0h ; test eax, edx
jne short loc_68eb36
mov dword ptr [esp + 010h], 02BCh
jmp near ptr loc_68f2a1
loc_68eb36:
mov edx, dword ptr [esp + 05Ch]
test dword ptr [edx + 046Ch], eax
je short loc_68eba7
mov eax, dword ptr [ecx + 014h]
test eax, eax
lea edx, [eax + 030h]
jne short loc_68eb4f
lea edx, [ecx + 4]
loc_68eb4f:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_68eb5e
lea eax, [ecx + 030h]
jmp short loc_68eb61
loc_68eb5e:
add eax, 4
loc_68eb61:
push edx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 5
jp short loc_68eba7
mov dword ptr [esp + 010h], 03FEh
jmp near ptr loc_68f2a1
loc_68eba7:
mov dword ptr [esp + 010h], 02C5h
jmp near ptr loc_68f2a1
loc_68ebb4:
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
je short loc_68ebcd
test dword ptr [ebp + 046Ch], ebx
je short loc_68ebcd
or byte ptr [eax + 042Dh], 080h
loc_68ebcd:
mov ebx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ebx + 046Ch]
mov edx, 0100h
db 085h,0C2h ; test edx, eax
je near ptr loc_68f0a9
mov ecx, dword ptr [ebx + 058Ch]
test ecx, ecx
je near ptr loc_68f0a9
fld dword ptr [ecx + 04C0h]
mov byte ptr [esp + 05Ch], 0
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 5
jp short loc_68ec0e
mov byte ptr [esp + 05Ch], 1
loc_68ec0e:
test dword ptr [ebp + 046Ch], edx
je near ptr loc_68ed83
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
je near ptr loc_68ed83
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02D4h
je short loc_68ec8c
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 03FEh
je short loc_68ec8c
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C5h
jne near ptr loc_68ef4a
test edi, edi
je short loc_68ec7f
fld dword ptr [edi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_68ec7f
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je near ptr loc_68ef4a
loc_68ec7f:
mov dword ptr [esp + 010h], 02D4h
jmp near ptr loc_68ef4a
loc_68ec8c:
mov edi, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edi + 058Ch]
add ecx, 044h
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_85a6f0]
fnstsw ax
test ah, 5
jp near ptr loc_68ed77
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fsubr dword ptr [esi + 014h]
fst dword ptr [esi + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp near ptr loc_68ef4a
mov edi, dword ptr [edi + 047Ch]
lea ecx, [edi + 034h]
call near ptr sub_4b8cc0
cmp eax, 024h
je near ptr loc_68ef4a
mov eax, dword ptr [ebp + 058Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_68ecfb
lea edx, [eax + 4]
loc_68ecfb:
mov eax, dword ptr [esi + 0Ch]
mov eax, dword ptr [eax + 058Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_68ed10
lea eax, [ecx + 030h]
jmp short loc_68ed13
loc_68ed10:
add eax, 4
loc_68ed13:
push edx
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr CVector__Sub
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 024h], edx
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_8599d4]
fnstsw ax
test ah, 5
jp near ptr loc_68ef4a
push 0
push ebp
mov ecx, esi
mov dword ptr [esp + 018h], 03E8h
call near ptr sub_68c3c0
test eax, eax
je near ptr loc_68ef4a
push eax
mov ecx, esi
call near ptr sub_68c6e0
jmp near ptr loc_68ef4a
loc_68ed77:
mov dword ptr [esi + 014h], 03F800000h
jmp near ptr loc_68ef4a
loc_68ed83:
add ecx, 044h
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp near ptr loc_68ee6a
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_68eda9
lea ecx, [ebp + 4]
loc_68eda9:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_68edb5
add eax, 030h
jmp short loc_68edb8
loc_68edb5:
lea eax, [ebx + 4]
loc_68edb8:
push ecx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_863204]
fnstsw ax
test ah, 5
jnp near ptr loc_68ef56
test edi, edi
je near ptr loc_68ef4a
mov eax, dword ptr [edi + 046Ch]
test ah, 1
jne near ptr loc_68ef4a
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_68ee19
lea ecx, [edi + 4]
loc_68ee19:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_68ee25
add eax, 030h
jmp short loc_68ee28
loc_68ee25:
lea eax, [ebx + 4]
loc_68ee28:
push ecx
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr CVector__Sub
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 024h], edx
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_863204]
fnstsw ax
test ah, 5
jnp near ptr loc_68ef56
jmp near ptr loc_68ef4a
loc_68ee6a:
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
je near ptr loc_68ef4a
mov al, byte ptr [esi + 01Ah]
test al, al
jne near ptr loc_68ef4a
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02BDh
je near ptr loc_68ef4a
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02BCh
je near ptr loc_68ef4a
mov eax, dword ptr [ebp + 058Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_68eebc
lea edx, [eax + 4]
loc_68eebc:
mov edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [edi + 058Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_68eed1
lea eax, [ecx + 030h]
jmp short loc_68eed4
loc_68eed1:
add eax, 4
loc_68eed4:
push edx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr CVector__MagnitudeSqr
fstp dword ptr [esp + 014h]
mov ecx, dword ptr [edi + 058Ch]
add ecx, 044h
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 1
je short loc_68ef30
fld dword ptr [esp + 014h]
fcomp dword ptr ds:[unk_85a700]
fnstsw ax
test ah, 041h
jne short loc_68ef4a
loc_68ef30:
mov ecx, dword ptr [esi + 010h]
mov al, byte ptr [ecx + 07C0h]
xor edx, edx
test al, al
setne dl
add edx, 02BCh
mov dword ptr [esp + 010h], edx
loc_68ef4a:
mov al, byte ptr [esp + 05Ch]
test al, al
je near ptr loc_68f2a1
loc_68ef56:
push ebp
lea ecx, [esp + 038h]
call near ptr ??0CEventAcquaintancePedHate@@QAE@PAVCPed@@@Z
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 058Ch]
fld dword ptr [eax + 04C0h]
xor edi, edi
fcomp dword ptr ds:[unk_859f80]
mov dword ptr [esp + 054h], edi
fnstsw ax
test ah, 5
jp short loc_68ef8b
mov word ptr [esp + 042h], 02C0h
jmp short loc_68efad
loc_68ef8b:
movsx edx, byte ptr [ecx + 0718h]
imul edx, edx, 01Ch
lea eax, [edx + ecx*1 + 05A0h]
neg eax
sbb eax, eax
and eax, 077h
add eax, 038Fh
mov word ptr [esp + 042h], ax
loc_68efad:
mov ecx, dword ptr [ecx + 047Ch]
push edi
lea edx, [esp + 038h]
push edx
add ecx, 068h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr [esi + 0Ch]
call near ptr _ZN4CPed26SetPedDefaultDecisionMakerEv
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
mov ecx, dword ptr [ecx + 0460h]
cmp eax, ecx
je short loc_68f00c
cmp ecx, edi
je short loc_68f00c
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_68f00c
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 058Ch]
mov ecx, dword ptr [eax + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push edi
lea edx, [esp + 038h]
push edx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
loc_68f00c:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
mov al, byte ptr [ecx + 0488h]
test al, al
mov dword ptr [esp + 05Ch], edi
jbe short loc_68f08b
mov ebx, 0464h
jmp short loc_68f030
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_68f030:
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [eax + 058Ch]
mov edi, dword ptr [ebx + edx*1]
test edi, edi
je short loc_68f06b
cmp edi, eax
je short loc_68f06b
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_68f06b
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [esp + 038h]
push ecx
lea ecx, [eax + 068h]
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, edi
call near ptr _ZN4CPed26SetPedDefaultDecisionMakerEv
loc_68f06b:
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edx + 058Ch]
mov eax, dword ptr [esp + 05Ch]
movzx edx, byte ptr [ecx + 0488h]
inc eax
add ebx, 4
cmp eax, edx
mov dword ptr [esp + 05Ch], eax
jl short loc_68f030
loc_68f08b:
lea ecx, [esp + 034h]
mov dword ptr [esp + 054h], 0FFFFFFFFh
mov dword ptr [esp + 034h], offset _ZTV25CEventAcquaintancePedHate
call near ptr _ZN21CEventAcquaintancePedD2Ev
jmp near ptr loc_68f2a1
loc_68f0a9:
test dword ptr [ebp + 046Ch], edx
je near ptr loc_68f1b1
mov edi, dword ptr [ebp + 058Ch]
test edi, edi
je near ptr loc_68f1b1
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_68f0d0
lea ecx, [edi + 4]
loc_68f0d0:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_68f0dc
add eax, 030h
jmp short loc_68f0df
loc_68f0dc:
lea eax, [ebx + 4]
loc_68f0df:
push ecx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr CVector__MagnitudeSqr
mov ecx, dword ptr [esp + 05Ch]
test ecx, ecx
je short loc_68f135
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_68f135
mov eax, dword ptr [ecx + 046Ch]
test ah, 1
jne short loc_68f135
xor cl, cl
jmp short loc_68f137
loc_68f135:
mov cl, 1
loc_68f137:
fcom dword ptr ds:[unk_8599d4]
fnstsw ax
test ah, 041h
jne short loc_68f15b
test cl, cl
fstp st(0)
je near ptr loc_68f2a1
mov dword ptr [esp + 010h], 02D4h
jmp near ptr loc_68f2a1
loc_68f15b:
mov eax, dword ptr [edi + 0590h]
fld dword ptr ds:[unk_8599d0]
cmp eax, 9
jne short loc_68f174
fstp st(0)
fld dword ptr ds:[unk_858c80]
loc_68f174:
mov al, byte ptr [edi + 03BAh]
cmp al, 037h
je short loc_68f182
cmp al, 036h
jne short loc_68f1a0
loc_68f182:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp near ptr loc_68f2a1
mov dword ptr [esp + 010h], 03E8h
jmp near ptr loc_68f2a1
loc_68f1a0:
fstp st(0)
mov dword ptr [esp + 010h], 03E8h
fstp st(0)
jmp near ptr loc_68f2a1
loc_68f1b1:
mov al, byte ptr [esi + 01Ah]
test al, al
jne near ptr loc_68f2a1
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
je near ptr loc_68f2a1
mov edi, dword ptr [ebp + 014h]
test edi, edi
lea ecx, [edi + 030h]
jne short loc_68f1d7
lea ecx, [ebp + 4]
loc_68f1d7:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_68f1e3
add eax, 030h
jmp short loc_68f1e6
loc_68f1e3:
lea eax, [ebx + 4]
loc_68f1e6:
push ecx
push eax
lea ecx, [esp + 030h]
push ecx
call near ptr CVector__Sub
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 024h], edx
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_85a6e8]
fnstsw ax
test ah, 041h
je short loc_68f277
test edi, edi
lea ecx, [edi + 030h]
jne short loc_68f229
lea ecx, [ebp + 4]
loc_68f229:
mov edx, dword ptr [ebp + 058Ch]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_68f23b
add eax, 030h
jmp short loc_68f23e
loc_68f23b:
lea eax, [edx + 4]
loc_68f23e:
push ecx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_859f80]
fnstsw ax
test ah, 041h
jne short loc_68f2a1
loc_68f277:
push 0
push ebp
mov ecx, esi
call near ptr sub_68c3c0
test eax, eax
je short loc_68f299
push eax
mov ecx, esi
call near ptr sub_68c6e0
test al, al
mov dword ptr [esp + 010h], 03E8h
jne short loc_68f2a1
loc_68f299:
mov dword ptr [esp + 010h], 02BDh
loc_68f2a1:
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
je near ptr loc_68f53c
cmp dword ptr [eax + 0590h], 9
jne near ptr loc_68f53c
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02D4h
mov edi, dword ptr [esp + 010h]
jne short loc_68f343
cmp edi, 0C8h
je short loc_68f2db
cmp edi, eax
jne short loc_68f343
loc_68f2db:
mov eax, dword ptr [ebp + 058Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_68f2ee
lea edx, [eax + 4]
loc_68f2ee:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_68f2fd
lea eax, [ecx + 030h]
jmp short loc_68f300
loc_68f2fd:
add eax, 4
loc_68f300:
push edx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 5
jp short loc_68f343
mov dword ptr [esp + 010h], 03FEh
jmp short loc_68f35e
loc_68f343:
cmp edi, 03FEh
je short loc_68f35e
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 03FEh
jne near ptr loc_68f53c
loc_68f35e:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_68f40e
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je near ptr loc_68f40e
mov eax, dword ptr [ebp + 058Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 018h
mov byte ptr [eax + 036h], cl
mov edx, dword ptr [ebp + 058Ch]
mov byte ptr [edx + 03BAh], 035h
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
movzx edx, byte ptr [ecx + 03D0h]
mov dword ptr [esp + 05Ch], edx
fild dword ptr [esp + 05Ch]
fadd dword ptr ds:[unk_85862c]
call near ptr __ftol2
mov ecx, dword ptr [ebp + 058Ch]
mov byte ptr [ecx + 03D0h], al
mov eax, dword ptr [ebp + 058Ch]
movzx edx, byte ptr [eax + 03D0h]
mov dword ptr [esp + 05Ch], edx
fild dword ptr [esp + 05Ch]
fstp dword ptr [eax + 03C8h]
mov eax, dword ptr [ebp + 058Ch]
mov byte ptr [eax + 03B9h], 2
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ebp + 058Ch]
mov eax, dword ptr [ecx + 058Ch]
mov dword ptr [edx + 041Ch], eax
jmp near ptr loc_68f53c
loc_68f40e:
mov eax, dword ptr [ebp + 058Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 018h
mov byte ptr [eax + 036h], cl
mov edx, dword ptr [ebp + 058Ch]
mov byte ptr [edx + 03BAh], 037h
mov eax, dword ptr [ebp + 058Ch]
mov byte ptr [eax + 03D0h], 014h
mov eax, dword ptr [ebp + 058Ch]
movzx ecx, byte ptr [eax + 03D0h]
mov dword ptr [esp + 05Ch], ecx
fild dword ptr [esp + 05Ch]
fstp dword ptr [eax + 03C8h]
mov edx, dword ptr [ebp + 058Ch]
mov byte ptr [edx + 03B9h], 2
mov eax, dword ptr [ebp + 058Ch]
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [eax + 041Ch], ecx
jmp near ptr loc_68f53c
loc_68f476:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 03E8h
je near ptr loc_68f53c
push 1
push ebp
mov ecx, esi
call near ptr sub_68c3c0
test eax, eax
je short loc_68f4a7
push eax
mov ecx, esi
call near ptr sub_68c6e0
test al, al
jne near ptr loc_68f53c
loc_68f4a7:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02BCh
je near ptr loc_68f53c
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02BDh
je short loc_68f53c
mov eax, dword ptr [ebp + 058Ch]
test eax, eax
je short loc_68f4fe
test dword ptr [ebp + 046Ch], ebx
jne short loc_68f506
mov al, byte ptr [esi + 01Ah]
test al, al
jne short loc_68f4fe
mov eax, dword ptr [esi + 010h]
mov al, byte ptr [eax + 07C0h]
xor ecx, ecx
test al, al
setne cl
add ecx, 02BCh
mov dword ptr [esp + 010h], ecx
jmp short loc_68f53c
loc_68f4fe:
test dword ptr [ebp + 046Ch], ebx
je short loc_68f534
loc_68f506:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C5h
jne short loc_68f534
test edi, edi
je short loc_68f534
fld dword ptr [edi + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_68f534
test dword ptr [edi + 046Ch], ebx
je short loc_68f53c
loc_68f534:
mov dword ptr [esp + 010h], 0516h
loc_68f53c:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_68f691
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_68f691
mov edi, dword ptr [eax + 058Ch]
test edi, edi
je near ptr loc_68f691
mov cl, byte ptr [edi + 0484h]
test cl, cl
jbe near ptr loc_68f691
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_68f57f
lea edx, [ebp + 4]
loc_68f57f:
mov eax, dword ptr [eax + 058Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_68f591
lea eax, [ecx + 030h]
jmp short loc_68f594
loc_68f591:
add eax, 4
loc_68f594:
push edx
push eax
lea eax, [esp + 030h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 028h], ecx
add esp, 0Ch
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 020h], edx
mov dword ptr [esp + 024h], eax
call near ptr CVector__Magnitude
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 5
jp near ptr loc_68f691
mov al, byte ptr [edi + 0488h]
test al, al
mov dword ptr [esp + 05Ch], 0
jbe near ptr loc_68f691
mov ebx, 0464h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_68f5f0:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
mov edi, dword ptr [ebx + edx*1]
test edi, edi
je short loc_68f66d
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_68f66d
mov ecx, dword ptr [edi + 047Ch]
push 03FEh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne short loc_68f66d
push 044h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 054h], 1
je short loc_68f650
push 0
push 8
push 046h
push 0428C0000h
push 0
push ebp
mov ecx, eax
call near ptr _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab
jmp short loc_68f652
loc_68f650:
xor eax, eax
loc_68f652:
mov edi, dword ptr [edi + 047Ch]
push 0
push 3
push eax
lea ecx, [edi + 4]
mov dword ptr [esp + 060h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_68f66d:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
mov eax, dword ptr [esp + 05Ch]
movzx ecx, byte ptr [edx + 0488h]
inc eax
add ebx, 4
cmp eax, ecx
mov dword ptr [esp + 05Ch], eax
jl near ptr loc_68f5f0
loc_68f691:
mov ebx, dword ptr [esp + 010h]
cmp ebx, 0C8h
db 0Fh,084h,012h,03h,00h,00h ; je 0x68f9b3
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push ebp
call dword ptr [edx + 018h]
test al, al
db 0Fh,084h,0FDh,02h,00h,00h ; je 0x68f9b3
mov ecx, dword ptr [esi + 8]
xor edi, edi
test ecx, ecx
je short loc_68f6d0
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, ebx
jne short loc_68f6d0
mov eax, dword ptr [esi + 8]
db 0E9h,0E7h,02h,00h,00h ; jmp 0x68f9b7
loc_68f6d0:
cmp ebx, 02D4h
db 0Fh,08Fh,029h,02h,00h,00h ; jg 0x68f905
db 0Fh,084h,0F9h,00h,00h,00h ; je 0x68f7db
lea eax, [ebx - 02BCh]
cmp eax, 9
db 0Fh,087h,0BEh,02h,00h,00h ; ja 0x68f9af
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x68f9e0]
dd offset loc_68f9e0
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x68f9cc]
dd offset jpt_68F6F8
loc_68f6ff:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 05Ch], eax
test eax, eax
mov dword ptr [esp + 054h], 6
je near ptr loc_68f8c0
mov edx, dword ptr [ebp + 058Ch]
push edx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov edi, eax
jmp near ptr loc_68f9b7
loc_68f732:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 05Ch], eax
test eax, eax
mov dword ptr [esp + 054h], 7
je near ptr loc_68f8c0
mov ecx, dword ptr [ebp + 058Ch]
push 0
push 0
push ecx
mov ecx, eax
call near ptr CTask_86EADC__constructor
mov edi, eax
jmp near ptr loc_68f9b7
loc_68f769:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 05Ch], eax
test eax, eax
mov dword ptr [esp + 054h], 8
je near ptr loc_68f8c0
mov edx, dword ptr [ebp + 058Ch]
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov edi, eax
jmp near ptr loc_68f9b7
loc_68f7a0:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 05Ch], eax
test eax, eax
mov dword ptr [esp + 054h], 0Ah
je near ptr loc_68f8c0
mov ecx, dword ptr [ebp + 058Ch]
push 0
push 1
push 0
push 0
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov edi, eax
jmp near ptr loc_68f9b7
loc_68f7db:
mov ecx, dword ptr [ebp + 058Ch]
test ecx, ecx
je near ptr def_68F6F8
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je near ptr loc_68f8c9
mov edx, dword ptr [eax + 058Ch]
test edx, edx
je near ptr loc_68f8c9
cmp dword ptr [ecx + 0590h], 9
push 02Ch
jne short loc_68f86c
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 054h], 2
je near ptr loc_68f8c0
mov edx, dword ptr [esi + 0Ch]
mov edx, dword ptr [edx + 058Ch]
movzx ecx, byte ptr [edx + 03D0h]
mov dword ptr [esp + 05Ch], ecx
push ecx
fild dword ptr [esp + 060h]
mov ecx, eax
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
push 2
push 035h
push edx
mov edx, dword ptr [ebp + 058Ch]
push edx
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov edi, eax
jmp near ptr loc_68f9b7
loc_68f86c:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 054h], 3
je short loc_68f8c0
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
movzx ecx, byte ptr [edx + 03D0h]
mov dword ptr [esp + 05Ch], ecx
push ecx
fild dword ptr [esp + 060h]
mov ecx, eax
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
push 2
push 012h
push edx
mov edx, dword ptr [ebp + 058Ch]
push edx
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov edi, eax
jmp near ptr loc_68f9b7
loc_68f8c0:
xor eax, eax
mov edi, eax
jmp near ptr loc_68f9b7
loc_68f8c9:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 05Ch], eax
test eax, eax
mov dword ptr [esp + 054h], 4
je short loc_68f8c0
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ebp + 058Ch]
push 041A00000h
push 2
push 037h
push ecx
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov edi, eax
jmp near ptr loc_68f9b7
loc_68f905:
mov eax, ebx
sub eax, 03E8h
je short loc_68f969
sub eax, 016h
je short loc_68f935
sub eax, 0118h
jne near ptr def_68F6F8
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_68f92c
mov ecx, esi
call near ptr _ZN4CPed26SetPedDefaultDecisionMakerEv
loc_68f92c:
xor edi, edi
mov eax, edi
jmp near ptr loc_68f9b7
loc_68f935:
push 044h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 05Ch], eax
test eax, eax
mov dword ptr [esp + 054h], 9
je short loc_68f99a
mov ecx, dword ptr [esi + 0Ch]
push 0
push 8
push 046h
push 0428C0000h
push 0
push ecx
mov ecx, eax
call near ptr _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab
jmp short loc_68f99c
loc_68f969:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 05Ch], eax
test eax, eax
mov dword ptr [esp + 054h], 5
je short loc_68f99a
mov edx, dword ptr [esi + 0Ch]
push 1
push 0
push 0
push 0
push -1
push edx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_68f99c
loc_68f99a:
xor eax, eax
loc_68f99c:
mov ecx, ebp
push 016h
mov dword ptr [esp + 058h], 0FFFFFFFFh
mov edi, eax
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
def_68F6F8:
mov eax, edi
jmp short loc_68f9b7
loc_68f9b3:
mov eax, dword ptr [esp + 018h]
loc_68f9b7:
mov ecx, dword ptr [esp + 04Ch]
pop edi
pop ebx
pop ebp
pop esi
mov dword ptr fs:[0], ecx
add esp, 048h
ret 4
jpt_68F6F8:
dd offset loc_68f732
dd offset loc_68f6ff
dd offset loc_68f7a0
dd offset loc_68f769
dd offset def_68F6F8
loc_68f9e0:
db 00h,01h,04h,04h,02h,04h,04h,04h,04h,03h,090h,090h,090h,090h,090h,090h
.text ends
end
