.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__ComputeTargetDoorToExit:near
extern CEventDraggedOutCar__ctor:near
extern CEventDraggedOutCar__dtor:near
extern CEventLeaderExitedCarAsDriver__ctor:near
extern CTask_86EF80__constructor:near
extern Pads:byte
extern _CEvent_86E6B0__constructor:near
extern _Z13FindPlayerPedi:near
extern _ZN10CGameLogic9SkipStateE:byte
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN10CPlayerPed15SetRealMoveAnimEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN14CDamageManager13SetDoorStatusEij:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN26CTaskComplexLeaveCarAndDieC2Ev:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN5CTasknwEj:near
extern _ZN6CEventnwEj:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK14CDamageManager13GetDoorStatusEi:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _ZNK4CPed7IsAliveEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern __ftol2:near
extern _eh_handler_63e990:near
extern dummy_63AB70:near
extern dummy_63AC80:near
extern dummy_64EEC0:near
extern dummy_64EEE0:near
extern fZero:byte
extern sniperZoomValue:byte
extern sub_56da80:near
extern sub_5f7f40:near
extern sub_600e20:near
extern sub_63ab90:near
extern sub_63ac10:near
extern sub_63acc0:near
extern sub_64ec90:near
extern sub_64ed90:near
extern sub_64ee10:near
extern sub_64ee70:near
extern sub_64ef70:near
extern sub_64f070:near
extern sub_64f1e0:near
extern sub_64f540:near
extern unk_86f104:byte
extern unk_86f108:byte
public _ZN20CTaskComplexEnterCar17CreateNextSubTaskEP4CPed
public loc_63e9ed
public loc_63ea13
public loc_63ea34
public loc_63ea50
public loc_63ea76
public loc_63eae9
public loc_63eb15
public loc_63eb4b
public loc_63eb5b
public loc_63eb5f
public loc_63eb65
public loc_63ebaa
public loc_63ebce
public loc_63ebe7
public loc_63ec84
public loc_63ecb4
public loc_63ece0
public loc_63ed39
public loc_63ed58
public loc_63ed7d
public loc_63eda5
public loc_63eddc
public loc_63ee0f
public loc_63ee4b
public loc_63ee5d
public loc_63ee7a
public loc_63ee9c
public loc_63eece
public loc_63eef2
public loc_63ef2f
public loc_63ef63
public loc_63efe4
public loc_63efe6
public loc_63f034
public loc_63f078
public loc_63f07a
public loc_63f11d
public loc_63f11f
public loc_63f152
public loc_63f17a
public loc_63f1b7
public loc_63f1dd
public loc_63f1e3
public loc_63f207
public loc_63f223
public loc_63f264
public loc_63f2c1
public loc_63f2e0
public loc_63f319
public loc_63f354
public loc_63f359
public loc_63f37a
public loc_63f3a2
public loc_63f440
public loc_63f46d
public loc_63f4a7
public loc_63f4a9
public loc_63f4e5
public loc_63f5b2
public loc_63f5f0
public loc_63f5f2
public loc_63f61e
public loc_63f642
public loc_63f666
public loc_63f68a
public loc_63f783
public loc_63f7bf
public loc_63f7c1
public loc_63f7ed
public loc_63f828
public loc_63f82f
public loc_63f850
public loc_63f871
public loc_63f874
public loc_63f89c
public loc_63f8a3
public loc_63f8a8
public loc_63f8af
public def_63EBE0
public def_63EA49
public loc_63f8cd
public jpt_63EA49
public loc_63f900
public jpt_63EBE0
public jpt_63F21C
public loc_63f94c
.text segment byte public use32 'CODE'
_ZN20CTaskComplexEnterCar17CreateNextSubTaskEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63e990
push eax
mov dword ptr fs:[0], esp
sub esp, 054h
push esi
mov esi, ecx
mov al, byte ptr [esi + 03Ch]
push edi
xor edi, edi
test al, al
db 0Fh,084h,0BDh,00h,00h,00h ; je 0x63ea76
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0328h
jg short loc_63ea34
cmp eax, 0320h
jge short loc_63e9ed
cmp eax, 02C0h
jg short loc_63ea13
je short loc_63e9ed
sub eax, 0C8h
je short loc_63e9ed
sub eax, 3
je short loc_63e9ed
sub eax, 5
db 0Fh,085h,0CBh,0Eh,00h,00h ; jne 0x63f8b8
loc_63e9ed:
mov edx, dword ptr [esp + 06Ch]
push edx
push 0516h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ea13:
sub eax, 02CBh
je short loc_63e9ed
sub eax, 4
je short loc_63e9ed
mov eax, edi
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ea34:
sub eax, 032Ah
cmp eax, 013h
db 0Fh,087h,076h,0Eh,00h,00h ; ja 0x63f8b8
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x63f900]
dd offset loc_63f900
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x63f8f4]
dd offset jpt_63EA49
loc_63ea50:
mov eax, dword ptr [esp + 06Ch]
push eax
push 0330h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ea76:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
db 0Fh,084h,04Ch,0Eh,00h,00h ; je 0x63f8cd
push eax
call near ptr dummy_64EEC0
add esp, 4
test al, al
db 0Fh,084h,03Bh,0Eh,00h,00h ; je 0x63f8cd
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push ebx
push ebp
call dword ptr [edx + 010h]
cmp eax, 0324h
db 0Fh,08Fh,060h,07h,00h,00h ; jg 0x63f207
db 0Fh,084h,0F8h,02h,00h,00h ; je 0x63eda5
cmp eax, 02CFh
jg near ptr loc_63ebce
db 0Fh,084h,0DEh,0Dh,00h,00h ; je 0x63f89c
cmp eax, 0D0h
jg near ptr loc_63eb4b
je short loc_63eae9
sub eax, 0C8h
db 0Fh,084h,0CDh,0Dh,00h,00h ; je 0x63f8a3
sub eax, 3
db 0Fh,085h,0D7h,0Dh,00h,00h ; jne 0x63f8b6
mov eax, dword ptr [esp + 074h]
push eax
db 0E9h,0BFh,0Dh,00h,00h ; jmp 0x63f8a8
loc_63eae9:
push -1
call near ptr _Z13FindPlayerPedi
mov edi, dword ptr [esp + 078h]
add esp, 4
cmp eax, edi
jne short loc_63eb15
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
push 0
add ecx, offset _ZN6CWorld7PlayersE
call near ptr sub_56da80
loc_63eb15:
test byte ptr [esi + 010h], 8
push edi
mov ecx, esi
push 0516h
db 0Fh,084h,088h,0Dh,00h,00h ; je 0x63f8af
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 024h]
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63eb4b:
sub eax, 02C0h
je short loc_63eb65
sub eax, 0Bh
db 0Fh,085h,05Bh,0Dh,00h,00h ; jne 0x63f8b6
loc_63eb5b:
mov eax, dword ptr [esp + 074h]
loc_63eb5f:
push eax
db 0E9h,043h,0Dh,00h,00h ; jmp 0x63f8a8
loc_63eb65:
mov eax, dword ptr [esp + 074h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
jne short loc_63eb5f
test byte ptr [esi + 010h], 1
je short loc_63ebaa
mov ecx, dword ptr [esi + 0Ch]
cmp dword ptr [ecx + 0590h], 5
jne short loc_63ebaa
push eax
push 02CBh
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ebaa:
push eax
push 0320h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ebce:
sub eax, 0320h
cmp eax, 3
db 0Fh,087h,0DAh,0Ch,00h,00h ; ja 0x63f8b6
mov ebx, dword ptr [esp + 074h]
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x63f914]
dd offset jpt_63EBE0
loc_63ebe7:
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [eax + 049h]
test cl, cl
db 0Fh,084h,0A7h,0Ch,00h,00h ; je 0x63f89c
mov ecx, dword ptr [eax + 034h]
mov dword ptr [esi + 014h], ecx
add eax, 038h
mov ecx, dword ptr [eax]
lea edx, [esi + 02Ch]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [eax + 8]
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr dummy_63AB70
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 0Ch]
push eax
push ecx
push edx
mov dword ptr [esi + 018h], eax
call near ptr sub_64ec90
add esp, 0Ch
test al, al
je near ptr loc_63ecb4
mov edi, dword ptr [esp + 074h]
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov ecx, edi
push 1
je short loc_63ec84
mov eax, dword ptr [edi + 0480h]
mov dword ptr [eax + 014h], 0
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov ecx, edi
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
push edi
push 032Ah
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ec84:
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 05Ch]
push edi
push 032Ah
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ecb4:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
call near ptr sub_64ed90
add esp, 8
test al, al
jne short loc_63ece0
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
call near ptr sub_64ee70
add esp, 8
test al, al
db 0Fh,084h,0C3h,0Bh,00h,00h ; je 0x63f8a3
loc_63ece0:
push ebx
mov ecx, esi
call near ptr sub_63ab90
push ebx
mov ecx, esi
call near ptr sub_63ac10
push ebx
mov ecx, esi
call near ptr dummy_63AC80
push ebx
mov ecx, esi
call near ptr sub_63acc0
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [eax + 0590h], 9
je short loc_63ed39
cmp dword ptr [eax + 0594h], 2
je short loc_63ed39
push ebx
push 0321h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ed39:
mov eax, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [eax + 02Ch]
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ed58:
mov edi, dword ptr [esi + 0Ch]
test edi, edi
je short loc_63ed7d
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_63ed7d
fld dword ptr [esi + 048h]
call near ptr __ftol2
mov byte ptr [edi + 03D0h], al
loc_63ed7d:
mov ecx, dword ptr [esp + 074h]
push ecx
push 0CBh
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63eda5:
mov ebx, dword ptr [esp + 074h]
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_63eddc
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [eax + 048h]
add eax, 044h
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fsqrt
fcomp dword ptr ds:[unk_86f104]
fnstsw ax
test ah, 041h
je short loc_63ee0f
loc_63eddc:
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_63ee4b
mov eax, dword ptr [esi + 0Ch]
fld dword ptr [eax + 048h]
add eax, 044h
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fstp st(2)
fstp st(0)
fsqrt
fcomp dword ptr ds:[unk_86f108]
fnstsw ax
test ah, 041h
jne short loc_63ee4b
loc_63ee0f:
mov edx, dword ptr [ebx + 01Ch]
or edx, 1
mov ecx, ebx
mov dword ptr [ebx + 01Ch], edx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov ecx, esi
push ebx
db 0Fh,085h,02Fh,05h,00h,00h ; jne 0x63f359
push 0D0h
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ee4b:
mov al, byte ptr [esi + 010h]
test al, 2
je short loc_63ee5d
and al, 0FDh
mov byte ptr [esi + 010h], al
push ebx
db 0E9h,04Bh,0Ah,00h,00h ; jmp 0x63f8a8
loc_63ee5d:
test al, 4
jne short loc_63ee7a
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push ebx
push edx
push eax
call near ptr sub_64ef70
add esp, 0Ch
test al, al
je near ptr loc_63f1e3
loc_63ee7a:
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
call near ptr sub_64f070
add esp, 8
test eax, eax
lea ebp, [esi + 040h]
mov dword ptr [ebp], eax
je short loc_63ee9c
push ebp
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63ee9c:
test byte ptr [esi + 010h], 4
jne near ptr loc_63ef63
mov eax, dword ptr [ebp]
test eax, eax
je short loc_63eece
push ebx
push eax
call near ptr sub_5f7f40
add esp, 8
test al, al
jne short loc_63eece
mov eax, dword ptr [ebp]
test dword ptr [eax + 046Ch], 020000000h
je near ptr loc_63ef63
loc_63eece:
mov eax, dword ptr [ebp]
test eax, eax
je short loc_63eef2
test byte ptr [esi + 010h], 1
je short loc_63eef2
mov ecx, dword ptr [esi + 0Ch]
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_63eef2
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
jmp short loc_63ef2f
loc_63eef2:
cmp dword ptr [ebp], 0
je near ptr loc_63f1e3
test byte ptr [esi + 010h], 1
jne near ptr loc_63f1e3
mov edi, dword ptr [esi + 0Ch]
mov eax, dword ptr [esi + 014h]
push eax
mov ecx, edi
push ecx
call near ptr sub_64f1e0
mov edx, dword ptr [ebp]
mov ecx, dword ptr [edi + eax*4 + 0464h]
add esp, 8
cmp edx, ecx
jne near ptr loc_63f1e3
mov eax, dword ptr [esi + 014h]
push eax
push edi
loc_63ef2f:
call near ptr sub_64ee10
add esp, 8
test al, al
mov ecx, esi
push ebx
db 0Fh,084h,017h,04h,00h,00h ; je 0x63f359
push 0326h
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63ef63:
mov ecx, dword ptr [ebp]
test ecx, ecx
je near ptr loc_63f034
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_63f034
cmp dword ptr ds:[_ZN10CGameLogic9SkipStateE], 2
jne near ptr loc_63f034
push ebx
push 0516h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov ecx, dword ptr [ebp]
push ecx
mov edi, eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov esi, eax
add esp, 4
test esi, esi
db 0Fh,084h,09h,09h,00h,00h ; je 0x63f8b6
mov edx, dword ptr [ebp]
push edx
lea ecx, [esi + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
db 0Fh,084h,0F5h,08h,00h,00h ; je 0x63f8b6
push 0Ch
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 074h], eax
test eax, eax
mov dword ptr [esp + 06Ch], 0
je short loc_63efe4
mov ecx, eax
call near ptr _CEvent_86E6B0__constructor
jmp short loc_63efe6
loc_63efe4:
xor eax, eax
loc_63efe6:
push eax
mov eax, dword ptr [ebp]
or ebx, 0FFFFFFFFh
push eax
lea ecx, [esp + 018h]
mov dword ptr [esp + 074h], ebx
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 010h]
push ecx
lea ecx, [esi + 030h]
mov dword ptr [esp + 070h], 1
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 010h]
mov dword ptr [esp + 06Ch], ebx
call near ptr _ZN16CEventGroupEventD2Ev
pop ebp
pop ebx
mov eax, edi
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f034:
cmp dword ptr [ebp], 0
je near ptr loc_63f17a
push ebx
push 0334h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
push 014h
mov edi, eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 074h], eax
test eax, eax
mov dword ptr [esp + 06Ch], 2
je short loc_63f078
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr CTask_86EF80__constructor
jmp short loc_63f07a
loc_63f078:
xor eax, eax
loc_63f07a:
mov edx, dword ptr [ebp]
mov ecx, dword ptr [edx + 047Ch]
push 1
push eax
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr sub_600e20
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [ebp]
mov ecx, dword ptr [eax + 0460h]
cmp ecx, edx
sete dl
lea ecx, [esp + 024h]
push edx
push ebx
push eax
call near ptr CEventDraggedOutCar__ctor
mov eax, dword ptr [ebp]
mov eax, dword ptr [eax + 047Ch]
push 1
lea ecx, [esp + 028h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 074h], 3
call near ptr _ZN11CEventGroup3AddER6CEventb
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ebp]
cmp dword ptr [edx + 0460h], eax
jne short loc_63f152
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov esi, eax
add esp, 4
test esi, esi
je short loc_63f152
mov eax, dword ptr [ebp]
push eax
lea ecx, [esi + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_63f152
push 014h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 074h], eax
test eax, eax
mov byte ptr [esp + 06Ch], 4
je short loc_63f11d
mov ecx, eax
call near ptr CEventLeaderExitedCarAsDriver__ctor
jmp short loc_63f11f
loc_63f11d:
xor eax, eax
loc_63f11f:
mov ecx, dword ptr [ebp]
push eax
push ecx
lea ecx, [esp + 018h]
mov byte ptr [esp + 074h], 3
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea edx, [esp + 010h]
push edx
lea ecx, [esi + 030h]
mov byte ptr [esp + 070h], 5
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 010h]
mov byte ptr [esp + 06Ch], 3
call near ptr _ZN16CEventGroupEventD2Ev
loc_63f152:
lea ecx, [esp + 024h]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr CEventDraggedOutCar__dtor
pop ebp
pop ebx
mov eax, edi
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f17a:
test byte ptr [esi + 010h], 4
je short loc_63f1e3
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne short loc_63f1dd
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [eax + 05A0h]
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
je short loc_63f1b7
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push edx
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
cmp eax, 2
jne short loc_63f1dd
loc_63f1b7:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
mov ecx, dword ptr [esi + 014h]
inc eax
push eax
push ecx
mov ecx, dword ptr [esi + 0Ch]
add ecx, 05A0h
call near ptr _ZN14CDamageManager13SetDoorStatusEij
loc_63f1dd:
push ebx
db 0E9h,0C5h,06h,00h,00h ; jmp 0x63f8a8
loc_63f1e3:
push ebx
push 0327h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f207:
sub eax, 0325h
cmp eax, 018h
db 0Fh,087h,0A1h,06h,00h,00h ; ja 0x63f8b6
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x63f94c]
dd offset loc_63f94c
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x63f924]
dd offset jpt_63F21C
loc_63f223:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
call near ptr sub_64ed90
add esp, 8
test al, al
jne short loc_63f264
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
call near ptr sub_64ee70
add esp, 8
test al, al
jne short loc_63f264
pop ebp
xor edi, edi
pop ebx
mov eax, edi
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f264:
mov edi, dword ptr [esp + 074h]
push edi
mov ecx, esi
call near ptr sub_63ab90
push edi
mov ecx, esi
call near ptr sub_63ac10
push edi
mov ecx, esi
call near ptr dummy_63AC80
push edi
mov ecx, esi
call near ptr sub_63acc0
mov eax, dword ptr [esi + 0Ch]
cmp dword ptr [eax + 0590h], 9
je short loc_63f2c1
cmp dword ptr [eax + 0594h], 2
je short loc_63f2c1
push edi
push 0321h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f2c1:
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 02Ch]
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f2e0:
mov edi, dword ptr [esp + 074h]
mov eax, dword ptr [esi + 040h]
mov ecx, dword ptr [esi + 0Ch]
push edi
push eax
push ecx
call near ptr sub_64f540
add esp, 0Ch
push edi
push 032Ch
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f319:
mov al, byte ptr [esi + 010h]
test al, 4
je short loc_63f37a
and al, 0FBh
mov byte ptr [esi + 010h], al
mov eax, dword ptr [esi + 040h]
test eax, eax
mov ecx, esi
je short loc_63f354
mov edx, dword ptr [esp + 074h]
push edx
push 033Dh
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f354:
mov eax, dword ptr [esp + 074h]
push eax
loc_63f359:
push 0516h
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f37a:
mov ecx, dword ptr [esp + 074h]
push ecx
push 0327h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f3a2:
mov ebp, dword ptr [esp + 074h]
mov edx, dword ptr [esi + 040h]
mov eax, dword ptr [esi + 0Ch]
push ebp
push edx
push eax
call near ptr sub_64f540
mov al, byte ptr [esi + 010h]
add esp, 0Ch
xor bl, bl
test al, 1
je near ptr loc_63f4a9
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_63f4a9
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne near ptr loc_63f4a9
mov eax, dword ptr [eax + 0594h]
cmp eax, 4
je near ptr loc_63f4a9
cmp eax, 3
je near ptr loc_63f4a9
mov ecx, offset Pads
call near ptr _ZN4CPad13GetAccelerateEv
movsx ecx, ax
mov dword ptr [esp + 074h], ecx
fild dword ptr [esp + 074h]
fcomp dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 1
je short loc_63f440
mov ecx, offset Pads
call near ptr _ZN4CPad8GetBrakeEv
movsx edx, ax
mov dword ptr [esp + 074h], edx
fild dword ptr [esp + 074h]
fcomp dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 1
jne short loc_63f4a9
loc_63f440:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
test eax, eax
je short loc_63f46d
mov ecx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
cmp eax, 2
jne short loc_63f4a7
loc_63f46d:
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
call near ptr sub_64ee10
add esp, 8
test al, al
je short loc_63f4a7
mov ecx, dword ptr [esi + 014h]
push ecx
mov ecx, dword ptr [esi + 0Ch]
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusEi
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
inc eax
push eax
push edx
add ecx, 05A0h
call near ptr _ZN14CDamageManager13SetDoorStatusEij
loc_63f4a7:
mov bl, 1
loc_63f4a9:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
call near ptr sub_64ee10
add esp, 8
test al, al
je short loc_63f4e5
test bl, bl
jne short loc_63f4e5
push ebp
push 0325h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f4e5:
test byte ptr [esi + 010h], 1
je near ptr loc_63f666
cmp dword ptr [esi + 014h], 8
jne near ptr loc_63f642
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
jne near ptr loc_63f642
mov edx, dword ptr [eax + 0384h]
mov ecx, dword ptr [edx + 0CCh]
shr ecx, 9
test cl, 1
jne near ptr loc_63f642
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je near ptr loc_63f61e
push 1
push ebp
push eax
lea ecx, [esp + 030h]
call near ptr CEventDraggedOutCar__ctor
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 0460h]
mov eax, dword ptr [eax + 047Ch]
push 1
lea ecx, [esp + 028h]
push ecx
mov ebx, 6
lea ecx, [eax + 068h]
mov dword ptr [esp + 074h], ebx
call near ptr _ZN11CEventGroup3AddER6CEventb
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edx + 0460h]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
push 034h
je short loc_63f5b2
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 074h], edi
test edi, edi
mov byte ptr [esp + 06Ch], 7
je short loc_63f5f0
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
push 0
push ecx
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
mov edx, dword ptr [esi + 0Ch]
add esp, 8
push eax
push edx
mov ecx, edi
call near ptr _ZN26CTaskComplexLeaveCarAndDieC2Ev
jmp short loc_63f5f2
loc_63f5b2:
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 074h], edi
test edi, edi
mov byte ptr [esp + 06Ch], 8
je short loc_63f5f0
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
push 1
push 0
push 0
push ecx
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
mov edx, dword ptr [esi + 0Ch]
add esp, 8
push eax
push edx
mov ecx, edi
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_63f5f2
loc_63f5f0:
xor eax, eax
loc_63f5f2:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 0460h]
mov ecx, dword ptr [edx + 047Ch]
push 1
push eax
mov byte ptr [esp + 074h], bl
call near ptr sub_600e20
lea ecx, [esp + 024h]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr CEventDraggedOutCar__dtor
loc_63f61e:
push ebp
push 0328h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f642:
push ebp
push 032Ch
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f666:
push ebp
push 032Bh
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f68a:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
mov ebp, dword ptr [esp + 074h]
je near ptr loc_63f871
push eax
call near ptr dummy_64EEC0
add esp, 4
test al, al
je near ptr loc_63f871
push ebp
call near ptr dummy_64EEE0
add esp, 4
test al, al
je near ptr loc_63f871
mov al, byte ptr [esi + 010h]
and al, 1
je near ptr loc_63f828
cmp dword ptr [esi + 014h], 8
jne near ptr loc_63f828
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je near ptr loc_63f7ed
push 1
push ebp
push eax
lea ecx, [esp + 050h]
call near ptr CEventDraggedOutCar__ctor
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
mov eax, dword ptr [ecx + 047Ch]
push 1
lea edx, [esp + 048h]
mov ebx, 9
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 074h], ebx
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je short loc_63f783
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 0460h]
fld dword ptr [edx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp short loc_63f783
push 034h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 074h], edi
test edi, edi
mov byte ptr [esp + 06Ch], 0Bh
je short loc_63f7bf
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
push 1
push 0
push 0
push ecx
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
mov edx, dword ptr [esi + 0Ch]
add esp, 8
push eax
push edx
mov ecx, edi
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
jmp short loc_63f7c1
loc_63f783:
push 034h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 074h], edi
test edi, edi
mov byte ptr [esp + 06Ch], 0Ah
je short loc_63f7bf
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0460h]
push 0
push ecx
push eax
call near ptr CCarEnterExit__ComputeTargetDoorToExit
mov edx, dword ptr [esi + 0Ch]
add esp, 8
push eax
push edx
mov ecx, edi
call near ptr _ZN26CTaskComplexLeaveCarAndDieC2Ev
jmp short loc_63f7c1
loc_63f7bf:
xor eax, eax
loc_63f7c1:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 0460h]
mov ecx, dword ptr [edx + 047Ch]
push 1
push eax
mov byte ptr [esp + 074h], bl
call near ptr sub_600e20
lea ecx, [esp + 044h]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr CEventDraggedOutCar__dtor
loc_63f7ed:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0384h]
mov edx, dword ptr [ecx + 0CCh]
shr edx, 9
test dl, 1
mov ecx, esi
push ebp
jne short loc_63f82f
push 0328h
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f828:
test al, al
mov ecx, esi
push ebp
je short loc_63f850
loc_63f82f:
push 032Ch
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f850:
push 032Bh
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f871:
push ebp
jmp short loc_63f8a8
loc_63f874:
mov eax, dword ptr [esp + 074h]
push eax
push 032Ch
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop ebp
pop ebx
mov edi, eax
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f89c:
mov edx, dword ptr [esp + 074h]
push edx
jmp short loc_63f8a8
loc_63f8a3:
mov ecx, dword ptr [esp + 074h]
push ecx
loc_63f8a8:
push 0516h
mov ecx, esi
loc_63f8af:
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov edi, eax
def_63EBE0:
pop ebp
pop ebx
def_63EA49:
mov eax, edi
pop edi
pop esi
mov ecx, dword ptr [esp + 054h]
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
loc_63f8cd:
mov edx, dword ptr [esp + 06Ch]
push edx
push 0516h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov ecx, dword ptr [esp + 05Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 060h
ret 4
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_63EA49:
dd offset loc_63e9ed
dd offset loc_63ea50
dd offset def_63EA49
loc_63f900:
db 00h,01h,01h,02h,02h,02h,00h,00h,02h,02h,00h,02h,02h,02h,02h,02h
db 02h,02h,02h,00h
jpt_63EBE0:
dd offset loc_63ebe7
dd offset loc_63ed39
dd offset loc_63eda5
dd offset loc_63ed58
jpt_63F21C:
dd offset loc_63f68a
dd offset loc_63f8a3
dd offset loc_63f3a2
dd offset loc_63f874
dd offset loc_63f223
dd offset loc_63f89c
dd offset loc_63f2e0
dd offset loc_63f319
dd offset loc_63eb5b
dd offset def_63EBE0
loc_63f94c:
db 00h,01h,02h,03h,09h,04h,05h,01h,09h,09h,09h,09h,06h,09h,09h,07h
db 09h,09h,09h,09h,09h,09h,09h,09h,08h,090h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
