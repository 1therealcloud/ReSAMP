.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming21GetDefaultCopCarModelEj:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CCivilianPedC2E8ePedTypej:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN18CTaskComplexWanderC2Eihbf:near
extern _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed16SetCurrentWeaponEi:near
extern _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej:near
extern _ZN4CPednwEj:near
extern _ZN5CTasknwEj:near
extern _ZN6CGangs18ChooseGangPedModelEs:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CCopPedC2E8eCopType:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix9SetRotateEfff:near
extern _ZN7CMatrixD2Ev:near
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern _ZTV21CTaskComplexWanderCop:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _eh_handler_461170:near
extern _rand:near
extern sub_616920:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_859000:byte
extern unk_86fcb0:byte
extern unk_8e4cd0:byte
extern unk_c091f4:byte
extern unk_c091f8:byte
extern unk_c091fc:byte
public _ZN11CRoadBlocks27GenerateRoadBlockPedsForCarEP8CVehiclei8ePedType
public loc_4612f8
public loc_46132d
public loc_461347
public loc_461361
public loc_461378
public def_461326
public loc_46138d
public loc_4613a0
public loc_4613bc
public loc_4613e2
public loc_4613e9
public loc_46143b
public loc_461442
public loc_461487
public loc_4614b2
public loc_461521
public loc_461548
public loc_46154a
public loc_46155b
public loc_461587
public loc_461589
public loc_461592
public loc_46159b
public loc_4615cc
public loc_4615d5
public loc_461620
public loc_461627
public loc_4616b9
public loc_4616bb
public loc_4616db
public loc_461707
public loc_461709
public loc_46175f
public loc_461764
public loc_4617e3
public loc_4617f2
public loc_4617f8
public loc_46181f
public loc_46185c
public loc_46185e
public loc_4618cc
public loc_4618e1
public jpt_461326
public loc_461910
.text segment byte public use32 'CODE'
_ZN11CRoadBlocks27GenerateRoadBlockPedsForCarEP8CVehiclei8ePedType:
push -1
push offset _eh_handler_461170
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0154h
push ebx
push ebp
xor ebx, ebx
push esi
push edi
mov dword ptr [esp + 014h], ebx
mov dword ptr [esp + 015Ch], ebx
mov dword ptr [esp + 0160h], ebx
push ebx
or ebp, 0FFFFFFFFh
push ebp
mov dword ptr [esp + 0174h], ebx
mov byte ptr [esp + 01Bh], bl
mov dword ptr [esp + 064h], 0BFC00000h
mov dword ptr [esp + 068h], 03FF33333h
mov dword ptr [esp + 06Ch], ebx
mov dword ptr [esp + 070h], 0BFC00000h
mov dword ptr [esp + 074h], 0C0266666h
mov dword ptr [esp + 078h], ebx
mov dword ptr [esp + 07Ch], 03FC00000h
mov dword ptr [esp + 080h], 03FF33333h
mov dword ptr [esp + 084h], ebx
mov dword ptr [esp + 088h], 03FC00000h
mov dword ptr [esp + 08Ch], 0C0266666h
mov dword ptr [esp + 090h], ebx
mov dword ptr [esp + 094h], 0BFC00000h
mov dword ptr [esp + 098h], ebx
mov dword ptr [esp + 09Ch], ebx
mov dword ptr [esp + 0A0h], 03FC00000h
mov dword ptr [esp + 0A4h], ebx
mov dword ptr [esp + 0A8h], ebx
mov dword ptr [esp + 0ACh], ebx
mov dword ptr [esp + 0B0h], 0404CCCCDh
mov dword ptr [esp + 0B4h], ebx
mov dword ptr [esp + 0B8h], 03FC00000h
mov dword ptr [esp + 0BCh], 0BFE66666h
mov dword ptr [esp + 0C0h], ebx
mov dword ptr [esp + 0C4h], ebx
mov dword ptr [esp + 0C8h], 0404CCCCDh
mov dword ptr [esp + 0CCh], ebx
mov dword ptr [esp + 0D0h], 0BFC00000h
mov dword ptr [esp + 0D4h], 0BFE66666h
mov dword ptr [esp + 0D8h], ebx
mov dword ptr [esp + 0DCh], 0BFC00000h
mov dword ptr [esp + 0E0h], ebx
mov dword ptr [esp + 0E4h], ebx
mov dword ptr [esp + 0E8h], 03FC00000h
mov dword ptr [esp + 0ECh], ebx
mov dword ptr [esp + 0F0h], ebx
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je short loc_4612f8
push ebx
push ebp
call near ptr _Z17FindPlayerVehicleib
add esp, 8
loc_4612f8:
mov eax, dword ptr [esp + 017Ch]
cmp eax, 6
db 0Fh,085h,085h,00h,00h,00h ; jne 0x46138d
mov edi, dword ptr [esp + 0174h]
movsx eax, word ptr [edi + 022h]
add eax, 0FFFFFE55h
cmp eax, 0ACh
db 077h,064h ; ja 0x461383
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x461910]
dd offset loc_461910
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4618fc]
dd offset jpt_461326
loc_46132d:
mov dword ptr [esp + 018h], 2
mov dword ptr [esp + 014h], 011Dh
mov byte ptr [esp + 013h], 1
jmp near ptr loc_4613e9
loc_461347:
mov dword ptr [esp + 018h], 4
mov dword ptr [esp + 014h], 011Eh
mov byte ptr [esp + 013h], 1
jmp near ptr loc_4613e9
loc_461361:
mov dword ptr [esp + 018h], 5
mov dword ptr [esp + 014h], 011Fh
mov byte ptr [esp + 013h], 1
jmp short loc_4613e9
loc_461378:
mov dword ptr [esp + 018h], ebx
mov byte ptr [esp + 013h], 1
jmp short loc_4613e9
def_461326:
mov dword ptr [esp + 018h], ebx
mov byte ptr [esp + 013h], bl
jmp short loc_4613e9
loc_46138d:
cmp eax, 7
jl short loc_4613e2
cmp eax, 010h
jg short loc_4613e2
xor esi, esi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4613a0:
mov ecx, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
cmp byte ptr [esi + ecx*1], bl
jbe short loc_4613bc
push esi
call near ptr _ZN6CGangs18ChooseGangPedModelEs
add esp, 4
cmp eax, ebp
mov dword ptr [esp + 014h], eax
jne short loc_4613e2
loc_4613bc:
inc esi
cmp esi, 0Ah
jl short loc_4613a0
cmp dword ptr [esp + 014h], ebp
jne short loc_4613e2
lea ecx, [esp + 011Ch]
mov dword ptr [esp + 016Ch], ebp
call near ptr _ZN7CMatrixD2Ev
xor al, al
jmp near ptr loc_4618e1
loc_4613e2:
mov edi, dword ptr [esp + 0174h]
loc_4613e9:
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov edx, dword ptr [eax + 024h]
push ebx
mov dword ptr [esp + 028h], edx
call near ptr _ZN10CStreaming21GetDefaultCopCarModelEj
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 024h]
mov al, byte ptr [edi + 04AEh]
fld dword ptr [esp + 028h]
add esp, 4
db 03Ah,0C3h ; cmp al, bl
fdiv st(0), st(1)
mov dword ptr [esp + 024h], ebx
fstp dword ptr [esp + 020h]
fstp st(0)
jbe near ptr loc_4618cc
mov ebp, dword ptr [esp + 0178h]
lea ebp, [ebp + ebp*2]
shl ebp, 3
jmp short loc_461442
loc_46143b:
mov edi, dword ptr [esp + 0174h]
loc_461442:
mov al, byte ptr [esp + 013h]
fld dword ptr [esp + 020h]
db 03Ah,0C3h ; cmp al, bl
mov eax, dword ptr [edi + 014h]
je short loc_461487
fmul dword ptr [esp + ebp*1 + 0ACh]
lea ecx, [esp + 044h]
fld dword ptr [esp + 020h]
lea edx, [esp + 0110h]
fmul dword ptr [esp + ebp*1 + 0A8h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + ebp*1 + 0A4h]
fstp dword ptr [esp + 044h]
fstp dword ptr [esp + 048h]
fstp dword ptr [esp + 04Ch]
jmp short loc_4614b2
loc_461487:
fmul dword ptr [esp + ebp*1 + 064h]
lea ecx, [esp + 050h]
fld dword ptr [esp + 020h]
lea edx, [esp + 0104h]
fmul dword ptr [esp + ebp*1 + 060h]
fld dword ptr [esp + 020h]
fmul dword ptr [esp + ebp*1 + 05Ch]
fstp dword ptr [esp + 050h]
fstp dword ptr [esp + 054h]
fstp dword ptr [esp + 058h]
loc_4614b2:
push ecx
push eax
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov esi, dword ptr [esp + 0188h]
mov dword ptr [esp + 034h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
cmp esi, 6
mov dword ptr [esp + 030h], eax
jne near ptr loc_46155b
mov esi, dword ptr [esp + 018h]
cmp esi, ebx
je short loc_461521
mov eax, dword ptr [esp + 014h]
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
je short loc_461521
push 07C4h
call near ptr _ZN4CPednwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
cmp eax, ebx
mov byte ptr [esp + 016Ch], 2
je short loc_461587
push ebx
mov ecx, eax
call near ptr _ZN7CCopPedC2E8eCopType
jmp short loc_461589
loc_461521:
push 07C4h
call near ptr _ZN4CPednwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
cmp eax, ebx
mov byte ptr [esp + 016Ch], 1
je short loc_461548
push esi
mov ecx, eax
call near ptr _ZN7CCopPedC2E8eCopType
jmp short loc_46154a
loc_461548:
xor eax, eax
loc_46154a:
cmp dword ptr [esp + 018h], ebx
mov byte ptr [esp + 016Ch], bl
mov esi, eax
jne short loc_46159b
jmp short loc_461592
loc_46155b:
push 079Ch
call near ptr _ZN4CPednwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
cmp eax, ebx
mov byte ptr [esp + 016Ch], 3
je short loc_461587
mov edx, dword ptr [esp + 014h]
push edx
push esi
mov ecx, eax
call near ptr _ZN12CCivilianPedC2E8ePedTypej
jmp short loc_461589
loc_461587:
xor eax, eax
loc_461589:
mov byte ptr [esp + 016Ch], bl
mov esi, eax
loc_461592:
mov ecx, eax
push 016h
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
loc_46159b:
lea eax, [esp + 028h]
push eax
call near ptr sub_616920
fld dword ptr [esp + 034h]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 02Ch]
add esp, 4
cmp eax, ebx
je short loc_4615cc
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_4615d5
loc_4615cc:
fstp dword ptr [esi + 8]
mov dword ptr [esi + 4], ecx
fstp dword ptr [esi + 0Ch]
loc_4615d5:
mov ecx, dword ptr [esi + 014h]
cmp ecx, ebx
je short loc_461620
mov edx, dword ptr [ecx + 030h]
mov eax, dword ptr [ecx + 034h]
push 0BFC90FDBh
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [ecx + 038h]
push ebx
push ebx
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 04Ch], edx
call near ptr _ZN7CMatrix9SetRotateEfff
fld dword ptr [esp + 038h]
mov eax, dword ptr [esi + 014h]
fadd dword ptr [eax + 030h]
fstp dword ptr [eax + 030h]
fld dword ptr [esp + 03Ch]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
fld dword ptr [esp + 040h]
fadd dword ptr [eax + 038h]
fstp dword ptr [eax + 038h]
jmp short loc_461627
loc_461620:
mov dword ptr [esi + 010h], 0BFC90FDBh
loc_461627:
cmp dword ptr [esp + 017Ch], 6
jne near ptr loc_4616db
push 050h
mov byte ptr [esi + 079Ch], 1
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 034h], edi
cmp edi, ebx
mov byte ptr [esp + 016Ch], 4
je short loc_4616b9
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[unk_86fcb0]
push eax
fmul dword ptr ds:[unk_858b14]
push 1
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
mov ecx, edi
push eax
push 1
call near ptr _ZN18CTaskComplexWanderC2Eihbf
mov dword ptr [edi], offset _ZTV21CTaskComplexWanderCop
mov dword ptr [edi + 028h], ebx
mov dword ptr [edi + 02Ch], ebx
mov dword ptr [edi + 030h], ebx
mov byte ptr [edi + 034h], bl
mov byte ptr [edi + 035h], bl
mov dword ptr [edi + 038h], ebx
mov dword ptr [edi + 03Ch], ebx
mov dword ptr [edi + 040h], ebx
mov dword ptr [edi + 044h], ebx
mov dword ptr [edi + 048h], ebx
mov byte ptr [edi + 04Ch], bl
mov byte ptr [edi + 04Dh], bl
jmp short loc_4616bb
loc_4616b9:
xor edi, edi
loc_4616bb:
mov eax, dword ptr [esi + 047Ch]
push ebx
push 3
push edi
lea ecx, [eax + 4]
mov byte ptr [esp + 0178h], bl
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov edi, dword ptr [esp + 0174h]
loc_4616db:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 034h], eax
cmp eax, ebx
mov byte ptr [esp + 016Ch], 5
je short loc_461707
push 041000000h
push ebx
push 1
push ebx
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_461709
loc_461707:
xor eax, eax
loc_461709:
mov ecx, dword ptr [esi + 047Ch]
push ebx
push 4
push eax
add ecx, 4
mov byte ptr [esp + 0178h], bl
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov edx, dword ptr [esi + 046Ch]
or edx, 01200000h
mov dword ptr [esi + 046Ch], edx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 02710h
mov dword ptr [esi + 054Ch], ecx
cmp byte ptr [esp + 013h], bl
mov eax, edx
je short loc_46175f
cmp dword ptr [esp + 0178h], 2
jne short loc_46175f
and eax, 0FDFFFFFFh
jmp short loc_461764
loc_46175f:
or eax, 02000000h
loc_461764:
mov dword ptr [esi + 046Ch], eax
lea eax, [esi + 058Ch]
push eax
mov ecx, edi
mov dword ptr [eax], edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
or dword ptr [esi + 0470h], 040h
mov eax, dword ptr [esi + 018h]
push ebx
push eax
call near ptr _ZN18CVisibilityPlugins13SetClumpAlphaEP7RpClumpi
mov edi, dword ptr [esp + 0184h]
add esp, 8
cmp edi, 6
je near ptr loc_46181f
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
lea ecx, [edi - 7]
shl ecx, 4
mov edi, dword ptr [ecx + unk_c091fc]
cmp edi, ebx
je short loc_4617e3
cmp eax, 021h
jl short loc_4617f2
cmp eax, 042h
jge short loc_4617f8
mov edi, dword ptr [ecx + unk_c091f8]
jmp short loc_4617f8
loc_4617e3:
mov edi, dword ptr [ecx + unk_c091f8]
cmp edi, ebx
je short loc_4617f2
cmp eax, 032h
jge short loc_4617f8
loc_4617f2:
mov edi, dword ptr [ecx + unk_c091f4]
loc_4617f8:
cmp edi, ebx
je short loc_46181f
push 061A9h
push edi
mov ecx, esi
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
push 1
push edi
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov edx, dword ptr [eax + 014h]
add esp, 8
push edx
mov ecx, esi
call near ptr _ZN4CPed16SetCurrentWeaponEi
loc_46181f:
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
push 038h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 8
mov dword ptr [esp + 034h], edi
cmp edi, ebx
mov byte ptr [esp + 016Ch], 6
je short loc_46185c
push 1
push ebx
push ebx
push ebx
push -1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, edi
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_46185e
loc_46185c:
xor eax, eax
loc_46185e:
push ebx
push eax
push 3
lea ecx, [esp + 0F8h]
mov byte ptr [esp + 0178h], bl
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push ebx
lea eax, [esp + 0F0h]
push eax
lea ecx, [esi + 068h]
mov byte ptr [esp + 0174h], 7
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 0ECh]
mov byte ptr [esp + 016Ch], bl
call near ptr _ZN19CEventScriptCommandD2Ev
mov ecx, dword ptr [esp + 0174h]
mov eax, dword ptr [esp + 024h]
movzx edx, byte ptr [ecx + 04AEh]
inc eax
add ebp, 0Ch
cmp eax, edx
mov dword ptr [esp + 024h], eax
jl near ptr loc_46143b
or ebp, 0FFFFFFFFh
loc_4618cc:
lea ecx, [esp + 011Ch]
mov dword ptr [esp + 016Ch], ebp
call near ptr _ZN7CMatrixD2Ev
mov al, 1
loc_4618e1:
mov ecx, dword ptr [esp + 0164h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0160h
ret
mov edi, edi
jpt_461326:
dd offset loc_46132d
dd offset loc_461361
dd offset loc_461347
dd offset loc_461378
dd offset def_461326
loc_461910:
db 00h,04h,04h,04h,04h,04h,01h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,02h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,03h,090h,090h,090h
.text ends
end
