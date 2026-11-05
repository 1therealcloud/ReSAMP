.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDraggedOutCar__ctor:near
extern CEventDraggedOutCar__dtor:near
extern CEventLeaderExitedCarAsDriver__ctor:near
extern CTask_86EF80__constructor:near
extern CTask_86EFAC__constructor:near
extern _CEvent_86E6B0__constructor:near
extern _ZN10CGameLogic9SkipStateE:byte
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN5CTasknwEj:near
extern _ZN6CEventnwEj:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle8IsDriverEPK4CPed:near
extern __ftol2:near
extern _eh_handler_63f970:near
extern _rand:near
extern aTaskentercar:byte
extern fZero:byte
extern g_ikChainMan:byte
extern sub_5f7f40:near
extern sub_600e20:near
extern sub_601bc0:near
extern sub_64edd0:near
extern sub_64ee10:near
extern sub_64ee50:near
extern sub_64ef00:near
extern sub_64ef70:near
extern sub_64f070:near
extern sub_64f1e0:near
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_858f40:byte
extern unk_859948:byte
extern unk_86eaa8:byte
extern unk_86f104:byte
extern unk_86f108:byte
public _ZN20CTaskComplexEnterCar37CreateNextSubTask_AfterSimpleCarAlignEP4CPed
public loc_63f9cd
public loc_63fa00
public loc_63fa21
public loc_63fa2b
public loc_63fa68
public loc_63fa72
public loc_63fa80
public loc_63fa9d
public loc_63fb18
public loc_63fb23
public loc_63fb2e
public loc_63fb68
public loc_63fbeb
public loc_63fbed
public loc_63fc0b
public loc_63fc2e
public loc_63fc5c
public loc_63fc80
public loc_63fcbd
public loc_63fcda
public loc_63fce0
public loc_63fcf1
public loc_63fd2d
public loc_63fd2f
public loc_63fdce
public loc_63fdd0
public loc_63fe03
public loc_63fe19
public loc_63fe22
public loc_63fe2c
public loc_63fe36
public loc_63fe6e
public loc_63fee7
public loc_63fee9
public loc_63ff20
public loc_63ff27
public loc_63ff3f
public loc_63ff45
public loc_63ff67
public loc_63ff6c
public loc_63ff9b
public loc_63ff9d
public loc_64000c
public loc_64000e
public loc_640089
public loc_64008b
public loc_6400ae
public loc_6400bc
public loc_640122
public loc_64012a
public loc_640130
public loc_640132
public loc_64013b
public loc_640150
public loc_6401ac
public loc_6401d4
public loc_640202
public loc_640273
public loc_64029b
public loc_6402cc
public loc_6402d0
.text segment byte public use32 'CODE'
_ZN20CTaskComplexEnterCar37CreateNextSubTask_AfterSimpleCarAlignEP4CPed:
push -1
push offset _eh_handler_63f970
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 04Ch
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 06Ch]
mov esi, ecx
mov ecx, edi
mov dword ptr [esp + 010h], 0
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_63f9cd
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
je short loc_63fa00
loc_63f9cd:
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_63fa2b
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
jne short loc_63fa2b
loc_63fa00:
mov edx, dword ptr [edi + 01Ch]
or edx, 1
mov ecx, edi
mov dword ptr [edi + 01Ch], edx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
mov ecx, esi
push edi
je short loc_63fa21
push 0516h
jmp near ptr loc_640132
loc_63fa21:
push 0D0h
jmp near ptr loc_640132
loc_63fa2b:
mov al, byte ptr [esi + 010h]
test al, 2
je short loc_63fa80
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
call near ptr sub_64edd0
add esp, 8
test al, al
push edi
je short loc_63fa72
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
call near ptr sub_64ee50
add esp, 0Ch
test al, al
mov ecx, esi
push edi
je short loc_63fa68
push 0322h
jmp near ptr loc_640132
loc_63fa68:
push 0323h
jmp near ptr loc_640132
loc_63fa72:
and byte ptr [esi + 010h], 0FDh
push 0516h
jmp near ptr loc_640130
loc_63fa80:
test al, 4
jne short loc_63fa9d
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 0Ch]
push edi
push ecx
push edx
call near ptr sub_64ef00
add esp, 0Ch
test al, al
jne near ptr loc_64013b
loc_63fa9d:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0590h]
mov ebx, 9
cmp ecx, ebx
je near ptr loc_63fe36
cmp dword ptr [eax + 0594h], 2
je near ptr loc_63fe36
mov ecx, dword ptr [esi + 014h]
push ecx
push eax
call near ptr sub_64edd0
add esp, 8
test al, al
push edi
je short loc_63fb2e
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
call near ptr sub_64ee50
add esp, 0Ch
test al, al
je short loc_63fb23
test byte ptr [esi + 010h], 6
jne short loc_63fb18
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0384h]
movzx edx, byte ptr [ecx + 0DEh]
add edx, 058h
cmp edx, 06Bh
jne short loc_63fb18
cmp dword ptr [esi + 014h], 0Ah
jne short loc_63fb18
mov ecx, dword ptr [eax + 0460h]
test ecx, ecx
je near ptr loc_64012a
loc_63fb18:
push edi
push 0322h
jmp near ptr loc_640130
loc_63fb23:
push edi
push 0323h
jmp near ptr loc_640130
loc_63fb2e:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
call near ptr sub_64ef70
add esp, 0Ch
test al, al
je near ptr loc_63fe19
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
call near ptr sub_64f070
add esp, 8
test eax, eax
lea ebp, [esi + 040h]
mov dword ptr [ebp], eax
je short loc_63fb68
push ebp
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63fb68:
mov ecx, dword ptr [ebp]
test ecx, ecx
je near ptr loc_63fc2e
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_63fc2e
cmp dword ptr ds:[_ZN10CGameLogic9SkipStateE], 2
jne near ptr loc_63fc2e
push edi
push 0516h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov ecx, dword ptr [ebp]
push ecx
mov dword ptr [esp + 014h], eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebx, eax
add esp, 4
test ebx, ebx
je near ptr loc_64013b
mov edx, dword ptr [ebp]
push edx
lea ecx, [ebx + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je near ptr loc_64013b
push 0Ch
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 06Ch], eax
test eax, eax
mov dword ptr [esp + 064h], 6
je short loc_63fbeb
mov ecx, eax
call near ptr _CEvent_86E6B0__constructor
jmp short loc_63fbed
loc_63fbeb:
xor eax, eax
loc_63fbed:
push eax
mov eax, dword ptr [ebp]
push eax
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
mov dword ptr [esp + 064h], 7
loc_63fc0b:
lea ecx, [esp + 014h]
push ecx
lea ecx, [ebx + 030h]
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
jmp near ptr loc_64013b
loc_63fc2e:
test byte ptr [esi + 010h], 4
jne near ptr loc_63fce0
mov eax, dword ptr [ebp]
test eax, eax
je short loc_63fc5c
push edi
push eax
call near ptr sub_5f7f40
add esp, 8
test al, al
jne short loc_63fc5c
mov edx, dword ptr [ebp]
test dword ptr [edx + 046Ch], 020000000h
je short loc_63fcda
loc_63fc5c:
mov eax, dword ptr [ebp]
test eax, eax
je short loc_63fc80
test byte ptr [esi + 010h], 1
je short loc_63fc80
mov ecx, dword ptr [esi + 0Ch]
push eax
call near ptr _ZNK8CVehicle8IsDriverEPK4CPed
test al, al
je short loc_63fc80
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
jmp short loc_63fcbd
loc_63fc80:
cmp dword ptr [ebp], 0
je near ptr loc_64012a
test byte ptr [esi + 010h], 1
jne near ptr loc_64012a
mov ebx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esi + 014h]
push edx
mov eax, ebx
push eax
call near ptr sub_64f1e0
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ebx + eax*4 + 0464h]
add esp, 8
cmp ecx, edx
jne near ptr loc_64012a
mov edx, dword ptr [esi + 014h]
push edx
push ebx
loc_63fcbd:
call near ptr sub_64ee10
add esp, 8
test al, al
mov ecx, esi
push edi
je near ptr loc_63fe22
push 0326h
jmp near ptr loc_640132
loc_63fcda:
test byte ptr [esi + 010h], 4
je short loc_63fcf1
loc_63fce0:
cmp dword ptr [ebp], 0
jne short loc_63fcf1
push edi
push 0516h
jmp near ptr loc_640130
loc_63fcf1:
push edi
push 0334h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
push 014h
mov dword ptr [esp + 014h], eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 06Ch], eax
test eax, eax
mov dword ptr [esp + 064h], 8
je short loc_63fd2d
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 0Ch]
push ecx
push edx
mov ecx, eax
call near ptr CTask_86EF80__constructor
jmp short loc_63fd2f
loc_63fd2d:
xor eax, eax
loc_63fd2f:
mov ecx, dword ptr [ebp]
mov ecx, dword ptr [ecx + 047Ch]
push 1
push eax
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr sub_600e20
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ebp]
mov edx, dword ptr [eax + 0460h]
cmp edx, ecx
sete cl
push ecx
push edi
push eax
lea ecx, [esp + 048h]
call near ptr CEventDraggedOutCar__ctor
mov edx, dword ptr [ebp]
mov eax, dword ptr [edx + 047Ch]
push 1
lea ecx, [esp + 040h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 06Ch], ebx
call near ptr _ZN11CEventGroup3AddER6CEventb
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ebp]
cmp dword ptr [edx + 0460h], eax
jne short loc_63fe03
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebx, eax
add esp, 4
test ebx, ebx
je short loc_63fe03
mov eax, dword ptr [ebp]
push eax
lea ecx, [ebx + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_63fe03
push 014h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 06Ch], eax
test eax, eax
mov byte ptr [esp + 064h], 0Ah
je short loc_63fdce
mov ecx, eax
call near ptr CEventLeaderExitedCarAsDriver__ctor
jmp short loc_63fdd0
loc_63fdce:
xor eax, eax
loc_63fdd0:
mov ecx, dword ptr [ebp]
push eax
push ecx
lea ecx, [esp + 030h]
mov byte ptr [esp + 06Ch], 9
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea edx, [esp + 028h]
push edx
lea ecx, [ebx + 030h]
mov byte ptr [esp + 068h], 0Bh
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 028h]
mov byte ptr [esp + 064h], 9
call near ptr _ZN16CEventGroupEventD2Ev
loc_63fe03:
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 064h], 0FFFFFFFFh
call near ptr CEventDraggedOutCar__dtor
jmp near ptr loc_64013b
loc_63fe19:
test byte ptr [esi + 010h], 4
mov ecx, esi
push edi
je short loc_63fe2c
loc_63fe22:
push 0516h
jmp near ptr loc_640132
loc_63fe2c:
push 0327h
jmp near ptr loc_640132
loc_63fe36:
mov ecx, dword ptr [esi + 014h]
push edi
push ecx
push eax
call near ptr sub_64ef70
add esp, 0Ch
test al, al
je near ptr loc_6400ae
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi + 0Ch]
push edx
push eax
call near ptr sub_64f070
add esp, 8
test eax, eax
lea ebp, [esi + 040h]
mov dword ptr [ebp], eax
je short loc_63fe6e
push ebp
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_63fe6e:
mov ecx, dword ptr [ebp]
test ecx, ecx
je near ptr loc_63ff27
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_63ff27
cmp dword ptr ds:[_ZN10CGameLogic9SkipStateE], 2
jne near ptr loc_63ff27
push edi
push 0516h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov ecx, dword ptr [ebp]
push ecx
mov ebx, eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov esi, eax
add esp, 4
test esi, esi
je short loc_63ff20
mov edx, dword ptr [ebp]
push edx
lea ecx, [esi + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_63ff20
push 0Ch
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 06Ch], eax
test eax, eax
mov dword ptr [esp + 064h], 0
je short loc_63fee7
mov ecx, eax
call near ptr _CEvent_86E6B0__constructor
jmp short loc_63fee9
loc_63fee7:
xor eax, eax
loc_63fee9:
push eax
mov eax, dword ptr [ebp]
or edi, 0FFFFFFFFh
push eax
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], edi
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 014h]
push ecx
lea ecx, [esi + 030h]
mov dword ptr [esp + 068h], 1
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 014h]
mov dword ptr [esp + 064h], edi
call near ptr _ZN16CEventGroupEventD2Ev
loc_63ff20:
mov eax, ebx
jmp near ptr loc_6402d0
loc_63ff27:
test byte ptr [esi + 010h], 4
mov ebx, 012h
jne short loc_63ff3f
cmp dword ptr [esi + 014h], ebx
jne short loc_63ff3f
push edi
push 0327h
jmp short loc_63ff45
loc_63ff3f:
push edi
push 0334h
loc_63ff45:
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov dword ptr [esp + 010h], eax
cmp dword ptr [esi + 014h], ebx
jne short loc_63ff67
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 0464h]
test eax, eax
mov ebx, 0Bh
je short loc_63ff6c
loc_63ff67:
mov ebx, 0Ah
loc_63ff6c:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 06Ch], eax
test eax, eax
mov dword ptr [esp + 064h], 2
je short loc_63ff9b
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 0Ch]
push 1
push edi
push ecx
push ebx
push edx
mov ecx, eax
call near ptr CTask_86EFAC__constructor
jmp short loc_63ff9d
loc_63ff9b:
xor eax, eax
loc_63ff9d:
mov ecx, dword ptr [ebp]
mov ecx, dword ptr [ecx + 047Ch]
push 1
push eax
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr sub_600e20
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [ebp]
cmp edx, dword ptr [eax + 0460h]
jne near ptr loc_64013b
mov ecx, dword ptr [eax + 0464h]
test ecx, ecx
je near ptr loc_64013b
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 06Ch], eax
test eax, eax
mov dword ptr [esp + 064h], 3
je short loc_64000c
mov ecx, dword ptr [esi + 020h]
mov edx, dword ptr [esi + 0Ch]
push 0
push edi
add ecx, 0C8h
push ecx
push 0Bh
push edx
mov ecx, eax
call near ptr CTask_86EFAC__constructor
jmp short loc_64000e
loc_64000c:
xor eax, eax
loc_64000e:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 0464h]
mov ecx, dword ptr [edx + 047Ch]
push 1
push eax
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr sub_600e20
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ebp]
cmp dword ptr [ecx + 0460h], eax
jne near ptr loc_64013b
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebx, eax
add esp, 4
test ebx, ebx
je near ptr loc_64013b
mov edx, dword ptr [ebp]
push edx
lea ecx, [ebx + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je near ptr loc_64013b
push 014h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 06Ch], eax
test eax, eax
mov dword ptr [esp + 064h], 4
je short loc_640089
mov ecx, eax
call near ptr CEventLeaderExitedCarAsDriver__ctor
jmp short loc_64008b
loc_640089:
xor eax, eax
loc_64008b:
push eax
mov eax, dword ptr [ebp]
push eax
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 06Ch], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
mov dword ptr [esp + 064h], 5
jmp near ptr loc_63fc0b
loc_6400ae:
test byte ptr [esi + 010h], 4
je short loc_6400bc
push edi
push 0516h
jmp short loc_640130
loc_6400bc:
mov eax, dword ptr [esi + 0Ch]
mov dl, byte ptr [eax + 036h]
and dl, 0F8h
cmp dl, 020h
jne short loc_64012a
cmp dword ptr [eax + 0590h], ebx
jne short loc_64012a
mov ecx, dword ptr [eax + 014h]
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_640122
fld dword ptr [ecx + 8]
fcomp dword ptr ds:[unk_858f40]
fnstsw ax
test ah, 041h
jne short loc_640122
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_640122
push edi
push 0327h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 0Ch]
or byte ptr [eax + 0614h], 8
jmp short loc_64013b
loc_640122:
push edi
push 0324h
jmp short loc_640130
loc_64012a:
push edi
push 0327h
loc_640130:
mov ecx, esi
loc_640132:
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov dword ptr [esp + 010h], eax
loc_64013b:
mov eax, dword ptr [esi + 0Ch]
test byte ptr [eax + 0429h], 2
jne near ptr loc_6402cc
mov ebp, 0464h
loc_640150:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + ebp*1]
test eax, eax
je near ptr loc_640202
mov ecx, dword ptr [edi + 047Ch]
push eax
call near ptr sub_601bc0
test al, al
jne short loc_6401ac
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + ebp*1]
push eax
push edi
call near ptr sub_5f7f40
add esp, 8
test al, al
jne short loc_6401ac
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86eaa8]
call near ptr __ftol2
mov ecx, 01770h
jmp short loc_6401d4
loc_6401ac:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
mov ecx, 07D0h
loc_6401d4:
push 0
push 3
push 015Eh
push 03F000000h
push 0
push 0
push 5
sub ecx, eax
push ecx
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + ebp*1]
push edi
push edx
push offset aTaskentercar
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_640202:
add ebp, 4
cmp ebp, 0484h
jl near ptr loc_640150
mov eax, dword ptr [esi + 0Ch]
mov eax, dword ptr [eax + 0460h]
test eax, eax
je near ptr loc_6402cc
mov ecx, dword ptr [edi + 047Ch]
push eax
call near ptr sub_601bc0
test al, al
jne short loc_640273
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 0460h]
push edx
push edi
call near ptr sub_5f7f40
add esp, 8
test al, al
jne short loc_640273
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_86eaa8]
call near ptr __ftol2
mov ecx, 01770h
jmp short loc_64029b
loc_640273:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 06Ch], eax
fild dword ptr [esp + 06Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
mov ecx, 07D0h
loc_64029b:
push 0
push 3
push 015Eh
push 03F000000h
push 0
push 0
sub ecx, eax
mov eax, dword ptr [esi + 0Ch]
push 5
push ecx
mov ecx, dword ptr [eax + 0460h]
push edi
push ecx
push offset aTaskentercar
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_6402cc:
mov eax, dword ptr [esp + 010h]
loc_6402d0:
mov ecx, dword ptr [esp + 05Ch]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 058h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
