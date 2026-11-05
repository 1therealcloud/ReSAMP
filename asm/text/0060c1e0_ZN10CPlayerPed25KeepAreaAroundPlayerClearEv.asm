.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskComplexSmartFleeEntity__ctor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN8CCarCtrl21PossiblyRemoveVehicleEP8CVehicle:near
extern _ZNK11CEventGroup14GetEventOfTypeEi:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern _ZNK4CPed7IsAliveEv:near
extern _eh_handler_60c1e0:near
extern fZero:byte
extern unk_858fe8:byte
extern unk_86f678:byte
extern unk_c09928:byte
extern unk_c18cf0:byte
public _ZN10CPlayerPed25KeepAreaAroundPlayerClearEv
public loc_60c210
public loc_60c29a
public loc_60c2c7
public loc_60c305
public loc_60c307
public loc_60c34c
public loc_60c353
public loc_60c37e
public loc_60c383
public loc_60c38f
public loc_60c392
public loc_60c3b2
public loc_60c3b5
public loc_60c402
public loc_60c436
public loc_60c482
public loc_60c48f
public loc_60c4ca
public loc_60c4cf
public loc_60c4e1
public loc_60c4e7
public loc_60c4f0
public loc_60c4fe
.text segment byte public use32 'CODE'
_ZN10CPlayerPed25KeepAreaAroundPlayerClearEv:
push -1
push offset _eh_handler_60c1e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov eax, dword ptr [edi + 047Ch]
xor ebx, ebx
mov dword ptr [esp + 014h], eax
or ebp, 0FFFFFFFFh
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_60c210:
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [ecx + ebx*4 + 0130h]
test esi, esi
je near ptr loc_60c353
cmp byte ptr [esi + 0484h], 1
jne near ptr loc_60c353
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_60c353
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_60c353
push esi
mov ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
jne near ptr loc_60c353
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je near ptr loc_60c34c
test byte ptr [esi + 0478h], 010h
jne near ptr loc_60c34c
mov ecx, dword ptr [esi + 047Ch]
push 038Fh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_60c29a
cmp dword ptr [eax + 0Ch], edi
je near ptr loc_60c353
loc_60c29a:
mov eax, dword ptr [esi + 047Ch]
push 020h
lea ecx, [eax + 068h]
call near ptr _ZNK11CEventGroup14GetEventOfTypeEi
test eax, eax
je short loc_60c2c7
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_60c2c7
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 038Fh
je near ptr loc_60c353
loc_60c2c7:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 068h], 0
je short loc_60c305
mov ecx, dword ptr ds:[unk_c18cf0]
mov edx, dword ptr ds:[unk_86f678]
push ecx
push edx
push 0186A0h
push 0447A0000h
push 0
push edi
mov ecx, eax
call near ptr CTaskComplexSmartFleeEntity__ctor
jmp short loc_60c307
loc_60c305:
xor eax, eax
loc_60c307:
push 0
push eax
push 3
lea ecx, [esp + 034h]
mov dword ptr [esp + 074h], ebp
mov dword ptr [eax + 030h], 4
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea eax, [esp + 02Ch]
push eax
lea ecx, [esi + 068h]
mov dword ptr [esp + 070h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 028h]
mov dword ptr [esp + 068h], ebp
call near ptr _ZN19CEventScriptCommandD2Ev
jmp short loc_60c353
loc_60c34c:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 054h]
loc_60c353:
inc ebx
cmp ebx, 010h
jl near ptr loc_60c210
mov eax, dword ptr [edi + 046Ch]
test ah, 1
je short loc_60c383
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_60c383
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_60c37e
lea eax, [ecx + 030h]
jmp short loc_60c392
loc_60c37e:
add eax, 4
jmp short loc_60c392
loc_60c383:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_60c38f
add eax, 030h
jmp short loc_60c392
loc_60c38f:
lea eax, [edi + 4]
loc_60c392:
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [edi + 014h]
test eax, eax
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 020h], edx
je short loc_60c3b2
add eax, 030h
jmp short loc_60c3b5
loc_60c3b2:
lea eax, [edi + 4]
loc_60c3b5:
mov ecx, dword ptr [eax]
push 0
push 0
push 0
push 1
push 0
mov dword ptr [esp + 03Ch], ecx
mov edx, dword ptr [eax + 4]
lea ecx, [esp + 054h]
push ecx
mov dword ptr [esp + 044h], edx
mov eax, dword ptr [eax + 8]
push 6
lea edx, [esp + 02Ch]
push edx
push 1
mov dword ptr [esp + 054h], eax
lea eax, [esp + 04Ch]
push 041700000h
push eax
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
xor edi, edi
add esp, 02Ch
cmp word ptr [esp + 010h], di
jle near ptr loc_60c4fe
mov bl, 9
loc_60c402:
mov ecx, dword ptr [esp + edi*4 + 040h]
cmp byte ptr [ecx + 04A4h], 2
je near ptr loc_60c4f0
mov al, byte ptr [ecx + 036h]
shr al, 3
test al, al
je near ptr loc_60c4f0
db 03Ah,0C3h ; cmp al, bl
je near ptr loc_60c4f0
mov edx, dword ptr [ecx + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_60c436
lea eax, [ecx + 4]
loc_60c436:
fld dword ptr [eax]
fsub dword ptr [esp + 01Ch]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 020h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 024h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858fe8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_60c482
mov byte ptr [ecx + 03BBh], 1
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 01388h
jmp short loc_60c4e1
loc_60c482:
test edx, edx
lea esi, [edx + 030h]
jne short loc_60c4ca
lea esi, [ecx + 4]
lea eax, [ecx + 4]
loc_60c48f:
fld dword ptr [esp + 020h]
fsub dword ptr [eax + 4]
fmul dword ptr [edx + 014h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esi]
fmul dword ptr [edx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60c4cf
mov byte ptr [ecx + 03BBh], 3
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 07D0h
mov dword ptr [ecx + 03BCh], eax
jmp short loc_60c4e7
loc_60c4ca:
lea eax, [edx + 030h]
jmp short loc_60c48f
loc_60c4cf:
mov byte ptr [ecx + 03BBh], bl
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 07D0h
loc_60c4e1:
mov dword ptr [ecx + 03BCh], edx
loc_60c4e7:
push ecx
call near ptr _ZN8CCarCtrl21PossiblyRemoveVehicleEP8CVehicle
add esp, 4
loc_60c4f0:
movsx eax, word ptr [esp + 010h]
inc edi
cmp edi, eax
jl near ptr loc_60c402
loc_60c4fe:
mov ecx, dword ptr [esp + 060h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
