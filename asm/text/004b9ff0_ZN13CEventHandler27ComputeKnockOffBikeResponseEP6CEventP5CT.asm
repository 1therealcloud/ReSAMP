.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDraggedOutCar__ctor:near
extern CEventDraggedOutCar__dtor:near
extern CEventLeaderExitedCarAsDriver__ctor:near
extern CPedDamageResponseCalculator__dtor:near
extern CTaskComplexDie__ctor:near
extern CTaskComplexFallAndGetUp__ctor:near
extern CTask_86EADC__constructor:near
extern CVector__Scale:near
extern _CEvent_85B2E0__destructor:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb:near
extern _ZN12CEventDamageD2Ev:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN24CTaskComplexInAirAndLandC2Ebb:near
extern _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb:near
extern _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb:near
extern _ZN5CTasknwEj:near
extern _ZN6CEventnwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK11CEventGroup14GetEventOfTypeEi:near
extern _ZNK12CEventDamage10AffectsPedEP4CPed:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern __ftol2:near
extern _eh_handler_4b9ff0:near
extern _rand:near
extern fMinusOne:byte
extern fZero:byte
extern g_InterestingEvents:byte
extern sub_4afc70:near
extern sub_4afcf0:near
extern sub_4aff60:near
extern sub_4b0020:near
extern sub_4b4aa0:near
extern sub_4b4ac0:near
extern unk_858b14:byte
extern unk_858b90:byte
extern unk_858f34:byte
public _ZN13CEventHandler27ComputeKnockOffBikeResponseEP6CEventP5CTaskS3_
public loc_4ba0be
public loc_4ba0d7
public loc_4ba15f
public loc_4ba17a
public loc_4ba198
public loc_4ba1bb
public loc_4ba1bf
public loc_4ba205
public loc_4ba221
public loc_4ba2c1
public loc_4ba2e4
public loc_4ba2f7
public loc_4ba30b
public loc_4ba342
public loc_4ba364
public loc_4ba3a0
public loc_4ba45b
public loc_4ba4a3
public loc_4ba4b4
public loc_4ba4e3
public loc_4ba4ea
public loc_4ba4f1
public def_4BA4DC
public loc_4ba530
public loc_4ba532
public loc_4ba53e
public loc_4ba557
public loc_4ba58a
public loc_4ba58c
public loc_4ba626
public loc_4ba628
public loc_4ba667
public loc_4ba669
public loc_4ba67e
public loc_4ba6af
public loc_4ba6b1
public loc_4ba6ec
public loc_4ba701
public loc_4ba752
public loc_4ba765
public loc_4ba776
public jpt_4BA4DC
.text segment byte public use32 'CODE'
_ZN13CEventHandler27ComputeKnockOffBikeResponseEP6CEventP5CTaskS3_:
push -1
push offset _eh_handler_4b9ff0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0C4h
push ebx
push ebp
push esi
mov esi, ecx
push edi
lea ecx, [esp + 054h]
xor ebp, ebp
call near ptr sub_4afc70
mov edi, dword ptr [esp + 0E4h]
mov eax, dword ptr [edi]
mov ecx, edi
mov dword ptr [esp + 0DCh], ebp
call dword ptr [eax + 4]
cmp eax, 8
jne near ptr loc_4ba0d7
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [edi + 038h]
push 0
push 1
push 2
push 3
push 036h
push ecx
push eax
lea ecx, [esp + 0ACh]
mov ebp, edi
call near ptr _ZN12CEventDamageC2EP7CEntityj11eWeaponType14ePedPieceTypeshbb
mov edx, dword ptr [esi]
push edx
lea ecx, [esp + 094h]
mov byte ptr [esp + 0E0h], 1
call near ptr _ZNK12CEventDamage10AffectsPedEP4CPed
test al, al
je short loc_4ba0be
mov ecx, dword ptr [edi + 028h]
mov eax, dword ptr [edi + 038h]
push 1
push 3
push 036h
push ecx
push eax
lea ecx, [esp + 048h]
call near ptr _ZN28CPedDamageResponseCalculatorC2EPK7CEntityf11eWeaponType14ePedPieceTypesb
mov eax, dword ptr [esi]
push 1
lea edx, [esp + 0CCh]
push edx
push eax
lea ecx, [esp + 040h]
mov byte ptr [esp + 0E8h], 2
call near ptr _ZN28CPedDamageResponseCalculator21ComputeDamageResponseEP4CPedR18CPedDamageResponseb
lea ecx, [esp + 034h]
mov byte ptr [esp + 0DCh], 1
call near ptr CPedDamageResponseCalculator__dtor
loc_4ba0be:
lea ecx, [esp + 090h]
mov byte ptr [esp + 0DCh], 0
call near ptr _ZN12CEventDamageD2Ev
jmp near ptr loc_4ba364
loc_4ba0d7:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 9
jne near ptr loc_4ba205
mov ebp, dword ptr [esi]
mov eax, dword ptr [ebp + 058Ch]
fld dword ptr [eax + 04Ch]
mov bl, byte ptr [edi + 024h]
fmul dword ptr ds:[unk_858f34]
add eax, 044h
test bl, bl
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858f34]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858f34]
fstp dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
mov eax, dword ptr [ebp + 014h]
jne short loc_4ba15f
fld dword ptr [eax + 018h]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [eax + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
mov dword ptr [esp + 010h], eax
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 02Ch]
jmp short loc_4ba1bb
loc_4ba15f:
cmp bl, 1
jne short loc_4ba17a
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
jmp short loc_4ba1bf
loc_4ba17a:
cmp bl, 2
jne short loc_4ba198
add eax, 010h
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
jmp short loc_4ba1bf
loc_4ba198:
push eax
lea ecx, [esp + 028h]
push 0BF800000h
push ecx
call near ptr CVector__Scale
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
loc_4ba1bb:
mov dword ptr [esp + 018h], edx
loc_4ba1bf:
mov edi, dword ptr [edi + 01Ch]
push 0
push 0
push 0
push 0
mov byte ptr [esp + 02Ch], bl
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [ebp + 058Ch]
push edi
push 0
push 042480000h
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 058h]
push edx
push eax
lea ecx, [esp + 0BCh]
call near ptr sub_4afcf0
mov byte ptr [esp + 0DCh], 3
jmp near ptr loc_4ba342
loc_4ba205:
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 023h
je short loc_4ba221
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 04Fh
jne near ptr loc_4ba364
loc_4ba221:
mov ecx, dword ptr [esi]
mov eax, dword ptr [ecx + 058Ch]
fld dword ptr [eax + 04Ch]
add eax, 044h
fmul dword ptr ds:[unk_858f34]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858f34]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858f34]
fstp dword ptr [esp + 034h]
fstp dword ptr [esp + 038h]
fstp dword ptr [esp + 03Ch]
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
mov edi, dword ptr [esi]
mov ebx, eax
test ebx, ebx
mov eax, dword ptr [edi + 014h]
jne short loc_4ba2c1
fld dword ptr [eax + 018h]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [eax + 014h]
fmul dword ptr ds:[fMinusOne]
fld dword ptr [eax + 010h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 010h], edx
fstp dword ptr [esp + 028h]
mov eax, dword ptr [esp + 028h]
mov dword ptr [esp + 014h], eax
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [esp + 018h], ecx
jmp short loc_4ba30b
loc_4ba2c1:
cmp ebx, 1
je short loc_4ba2f7
cmp ebx, 2
jne short loc_4ba2e4
add eax, 010h
mov ecx, dword ptr [eax]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], eax
jmp short loc_4ba30b
loc_4ba2e4:
push eax
lea ecx, [esp + 028h]
push 0BF800000h
push ecx
call near ptr CVector__Scale
add esp, 0Ch
loc_4ba2f7:
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 018h], edx
loc_4ba30b:
mov edx, dword ptr [edi + 058Ch]
push 0
push 0
push 0
push 0
push ebx
push 033h
push 0
push 042480000h
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 058h]
push ecx
push edx
lea ecx, [esp + 0BCh]
call near ptr sub_4afcf0
mov byte ptr [esp + 0DCh], 4
loc_4ba342:
lea ecx, [esp + 054h]
push eax
call near ptr sub_4b4aa0
lea ecx, [esp + 090h]
mov byte ptr [esp + 0DCh], 0
call near ptr _CEvent_85B2E0__destructor
lea ebp, [esp + 054h]
loc_4ba364:
mov ebx, dword ptr [ebp + 038h]
test ebx, ebx
mov eax, dword ptr [ebp + 02Ch]
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], eax
db 0Fh,084h,0FCh,03h,00h,00h ; je 0x4ba776
mov eax, dword ptr [esi]
cmp dword ptr [ebx + 0460h], eax
je short loc_4ba3a0
cmp dword ptr [ebx + 0464h], eax
je short loc_4ba3a0
cmp dword ptr [ebx + 0468h], eax
je short loc_4ba3a0
cmp dword ptr [ebx + 046Ch], eax
db 0Fh,085h,0D6h,03h,00h,00h ; jne 0x4ba776
loc_4ba3a0:
push eax
push 010h
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
mov ecx, dword ptr [esi]
push ecx
mov ecx, ebp
call near ptr sub_4b4ac0
test al, al
db 0Fh,084h,0A6h,03h,00h,00h ; je 0x4ba765
mov edx, dword ptr [esi]
push edx
mov ecx, ebp
call near ptr sub_4aff60
mov eax, dword ptr [esi]
push eax
mov ecx, ebp
call near ptr sub_4b0020
mov cl, byte ptr [ebp + 036h]
cmp cl, 035h
mov edi, eax
mov eax, dword ptr [esi]
jne near ptr loc_4ba4b4
and dword ptr [eax + 046Ch], 0FFFFFFFEh
mov eax, dword ptr [esi]
and dword ptr [eax + 046Ch], 0FFFFFFFDh
mov eax, dword ptr [esi]
or dword ptr [eax + 046Ch], 0200h
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 0100h
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 08000000h
mov ecx, dword ptr [esi]
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4ba45b
push 010h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov byte ptr [esp + 0DCh], 5
je short loc_4ba4a3
push 0
push 0
mov ecx, eax
call near ptr _ZN24CTaskComplexInAirAndLandC2Ebb
mov byte ptr [esp + 0DCh], 0
mov dword ptr [esi + 024h], eax
db 0E9h,0A6h,02h,00h,00h ; jmp 0x4ba701
loc_4ba45b:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov byte ptr [esp + 0DCh], 6
je short loc_4ba4a3
movsx edx, byte ptr [ebp + 036h]
push 0
push 0
push 0
push 0
push 0
push 040800000h
push edi
push 0
push edx
mov ecx, eax
call near ptr CTaskComplexDie__ctor
mov byte ptr [esp + 0DCh], 0
mov dword ptr [esi + 024h], eax
db 0E9h,05Eh,02h,00h,00h ; jmp 0x4ba701
loc_4ba4a3:
xor eax, eax
mov byte ptr [esp + 0DCh], al
mov dword ptr [esi + 024h], eax
db 0E9h,04Dh,02h,00h,00h ; jmp 0x4ba701
loc_4ba4b4:
fld dword ptr [eax + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
db 0Fh,08Ah,08Ch,00h,00h,00h ; jp 0x4ba557
cmp edi, 0BFh
db 075h,023h ; jne 0x4ba4f6
movsx eax, byte ptr [ebp + 034h]
cmp eax, 3
db 077h,01Ah ; ja 0x4ba4f6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4ba7a8]
dd offset jpt_4BA4DC
loc_4ba4e3:
mov edi, 06Ah
jmp short def_4BA4DC
loc_4ba4ea:
mov edi, 019h
jmp short def_4BA4DC
loc_4ba4f1:
mov edi, 01Bh
def_4BA4DC:
push 028h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
test eax, eax
mov byte ptr [esp + 0DCh], 7
je short loc_4ba530
movsx ecx, byte ptr [ebp + 036h]
push 0
push 0
push 0
push 0
push 0
push 040800000h
push edi
push 0
push ecx
mov ecx, eax
call near ptr CTaskComplexDie__ctor
jmp short loc_4ba532
loc_4ba530:
xor eax, eax
loc_4ba532:
mov dword ptr [esi + 024h], eax
mov esi, dword ptr [esi]
and dword ptr [esi + 046Ch], 0FFFFFFFEh
loc_4ba53e:
cmp dword ptr [ebx + 0590h], 9
jne near ptr loc_4ba776
and byte ptr [ebx + 0614h], 0EFh
jmp near ptr loc_4ba776
loc_4ba557:
test cl, cl
je near ptr loc_4ba701
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov byte ptr [esp + 0DCh], 8
je short loc_4ba58a
mov edx, dword ptr [esp + 020h]
push edx
push 0
push edi
mov ecx, eax
call near ptr CTaskComplexFallAndGetUp__ctor
jmp short loc_4ba58c
loc_4ba58a:
xor eax, eax
loc_4ba58c:
mov dword ptr [esi + 024h], eax
mov eax, dword ptr [esi]
push eax
mov byte ptr [esp + 0E0h], 0
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebx, eax
add esp, 4
test ebx, ebx
je near ptr loc_4ba6ec
mov ecx, dword ptr [esi]
lea edi, [ebx + 8]
push ecx
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
jne near ptr loc_4ba67e
test byte ptr [ebp + 035h], 1
jne near ptr loc_4ba67e
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je near ptr loc_4ba6ec
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_4ba6ec
mov eax, dword ptr [eax + 047Ch]
push 8
lea ecx, [eax + 068h]
call near ptr _ZNK11CEventGroup14GetEventOfTypeEi
test eax, eax
jne near ptr loc_4ba6ec
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov byte ptr [esp + 0DCh], 9
je short loc_4ba626
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
jmp short loc_4ba628
loc_4ba626:
xor edi, edi
loc_4ba628:
mov edx, dword ptr [esi + 024h]
push edx
mov ecx, edi
mov byte ptr [esp + 0E0h], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov byte ptr [esp + 0DCh], 0Ah
je short loc_4ba667
mov ecx, dword ptr [esp + 01Ch]
push 1
push 0
push ecx
mov ecx, eax
call near ptr CTask_86EADC__constructor
jmp short loc_4ba669
loc_4ba667:
xor eax, eax
loc_4ba669:
push eax
mov ecx, edi
mov byte ptr [esp + 0E0h], 0
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
mov dword ptr [esi + 024h], edi
jmp short loc_4ba6ec
loc_4ba67e:
mov edx, dword ptr [esi]
push edx
mov ecx, edi
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_4ba6ec
push 014h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov byte ptr [esp + 0DCh], 0Bh
je short loc_4ba6af
mov ecx, eax
call near ptr CEventLeaderExitedCarAsDriver__ctor
jmp short loc_4ba6b1
loc_4ba6af:
xor eax, eax
loc_4ba6b1:
push eax
mov eax, dword ptr [esi]
push eax
lea ecx, [esp + 03Ch]
mov byte ptr [esp + 0E4h], 0
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 034h]
push ecx
lea ecx, [ebx + 030h]
mov byte ptr [esp + 0E0h], 0Ch
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 034h]
mov byte ptr [esp + 0DCh], 0
call near ptr _ZN16CEventGroupEventD2Ev
loc_4ba6ec:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 046Ch]
mov ebx, dword ptr [esp + 01Ch]
and ecx, 0FFFFFFFEh
mov dword ptr [eax + 046Ch], ecx
loc_4ba701:
mov eax, dword ptr [ebp + 030h]
test eax, eax
je near ptr loc_4ba53e
xor edx, edx
mov dl, byte ptr [ebp + 035h]
lea ecx, [esp + 034h]
and edx, 0FFFFFF01h
push edx
push eax
push ebx
call near ptr CEventDraggedOutCar__ctor
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + 047Ch]
push 1
lea ecx, [esp + 038h]
push ecx
lea ecx, [eax + 068h]
mov byte ptr [esp + 0E4h], 0Dh
call near ptr _ZN11CEventGroup3AddER6CEventb
cmp dword ptr [ebx + 0590h], 9
jne short loc_4ba752
or byte ptr [ebx + 0614h], 010h
loc_4ba752:
lea ecx, [esp + 034h]
mov byte ptr [esp + 0DCh], 0
call near ptr CEventDraggedOutCar__dtor
jmp short loc_4ba776
loc_4ba765:
mov esi, dword ptr [esi]
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_4ba776
and dword ptr [esi + 01Ch], 0FFFFFFFEh
loc_4ba776:
lea ecx, [esp + 054h]
mov dword ptr [esp + 0DCh], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
mov ecx, dword ptr [esp + 0D4h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0D0h
ret 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_4BA4DC:
dd offset loc_4ba4e3
dd offset loc_4ba4ea
dd offset loc_4ba4ea
dd offset loc_4ba4f1
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
