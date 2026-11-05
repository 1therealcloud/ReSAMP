.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern CPathNode__GetCoors:near
extern CPlaceable__SetPositionVector:near
extern CPlaceable__getTopVector:near
extern CVector__Scale_0:near
extern TheCamera:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN21CEventAcquaintancePedD2Ev:near
extern _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif:near
extern _ZN5CBike19PlaceOnRoadProperlyEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb:near
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN8CCarCtrl20ChoosePoliceCarModelEj:near
extern _ZN8CCarCtrl32GetNewVehicleDependingOnCarModelEih:near
extern _ZN8CCarCtrl34SetUpDriverAndPassengersForVehicleEP8CVehicleiibbi:near
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern _ZTV25CEventAcquaintancePedHate:byte
extern __ftol2:near
extern _eh_handler_42c2b0:near
extern _rand:near
extern fZero:byte
extern unk_85862c:byte
extern unk_858b14:byte
extern unk_858b90:byte
extern unk_858fec:byte
extern unk_8e4cd0:byte
extern unk_96f854:byte
extern unk_c0bc38:byte
public _ZN8CCarCtrl17CreatePoliceChaseEP8CVehiclei12CNodeAddress
public loc_42c2f3
public loc_42c31e
public loc_42c3cd
public loc_42c412
public loc_42c429
public loc_42c43e
public loc_42c457
public loc_42c459
public loc_42c472
public loc_42c4d3
public loc_42c50b
public loc_42c618
public loc_42c61d
public loc_42c653
public loc_42c65f
public loc_42c66e
public loc_42c69c
public loc_42c69e
.text segment byte public use32 'CODE'
_ZN8CCarCtrl17CreatePoliceChaseEP8CVehiclei12CNodeAddress:
mov eax, dword ptr fs:[0]
fld dword ptr ds:[unk_c0bc38]
fcomp dword ptr ds:[fZero]
push -1
push offset _eh_handler_42c2b0
push eax
mov dword ptr fs:[0], esp
sub esp, 08Ch
fnstsw ax
push ebx
test ah, 044h
mov ebx, dword ptr [esp + 0A4h]
push ebp
push esi
push edi
jnp short loc_42c31e
cmp ebx, 0Eh
jl short loc_42c2f3
cmp ebx, 017h
jle short loc_42c31e
loc_42c2f3:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858b90]
call near ptr __ftol2
test eax, eax
jne near ptr loc_42c457
loc_42c31e:
push 1
call near ptr _ZN8CCarCtrl20ChoosePoliceCarModelEj
add esp, 4
cmp eax, -1
jle near ptr loc_42c457
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
jne near ptr loc_42c457
push 1
push eax
call near ptr _ZN8CCarCtrl32GetNewVehicleDependingOnCarModelEih
mov esi, eax
add esp, 8
test esi, esi
je near ptr loc_42c457
movzx ecx, word ptr [esp + 0B6h]
movzx eax, word ptr [esp + 0B4h]
imul ecx, ecx, 01Ch
lea edx, [esp + 06Ch]
push edx
add ecx, dword ptr [eax*4 + unk_96f854]
call near ptr CPathNode__GetCoors
mov ecx, dword ptr [eax]
push 0
push 0
push 1
push 0
push 0
push 0
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 4]
push 1
mov dword ptr [esp + 034h], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 060h]
push edx
mov dword ptr [esp + 040h], eax
lea eax, [esp + 038h]
push 0447A0000h
push eax
mov dword ptr [esp + 03Ch], 04E6E6B28h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42c3cd
mov ecx, dword ptr [esp + 048h]
mov dword ptr [esp + 010h], ecx
loc_42c3cd:
push 0
push 0
push 1
push 0
push 0
push 0
push 1
lea edx, [esp + 040h]
push edx
lea eax, [esp + 060h]
push eax
lea ecx, [esp + 038h]
push 0C47A0000h
push ecx
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42c43e
fld dword ptr [esp + 048h]
fsub dword ptr [esp + 01Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42c412
fchs
loc_42c412:
fld dword ptr [esp + 010h]
fsub dword ptr [esp + 01Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42c429
fchs
loc_42c429:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_42c43e
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 010h], edx
loc_42c43e:
fld dword ptr [esp + 010h]
mov ecx, esi
fcomp dword ptr ds:[unk_858fec]
fnstsw ax
test ah, 041h
jne short loc_42c472
mov eax, dword ptr [esi]
push 1
call dword ptr [eax]
loc_42c457:
xor al, al
loc_42c459:
mov ecx, dword ptr [esp + 09Ch]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 098h
ret
loc_42c472:
mov edx, dword ptr [esi]
call dword ptr [edx + 0D4h]
fadd dword ptr [esp + 010h]
mov edi, dword ptr [esp + 0ACh]
fstp dword ptr [esp + 01Ch]
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 024h]
mov dword ptr [esp + 010h], ecx
mov ecx, edi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
mov ebp, dword ptr [esp + 010h]
jne short loc_42c4d3
push ebp
lea edx, [esp + 018h]
push edx
mov ecx, offset TheCamera
call near ptr CCamera__IsSphereVisible
test al, al
je short loc_42c4d3
mov dword ptr [esp + 020h], 1
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
jmp short loc_42c457
loc_42c4d3:
push 0
push 0
push 1
push 1
push 0
push 0
push 2
lea eax, [esp + 03Ch]
push eax
push 1
lea ecx, [esp + 038h]
push ebp
push ecx
call near ptr _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
cmp word ptr [esp + 020h], 0
je short loc_42c50b
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx]
jmp near ptr loc_42c457
loc_42c50b:
movzx ecx, byte ptr [edi + 03D0h]
mov al, byte ptr [edi + 036h]
mov dword ptr [esp + 010h], ecx
and al, 7
fild dword ptr [esp + 010h]
or al, 018h
mov byte ptr [edi + 036h], al
mov byte ptr [edi + 03B9h], 2
fadd dword ptr ds:[unk_85862c]
call near ptr __ftol2
or byte ptr [edi + 042Eh], 8
movzx edx, al
push 03CA3D70Ah
mov dword ptr [esp + 014h], edx
push ecx
fild dword ptr [esp + 018h]
mov byte ptr [edi + 03D0h], al
lea eax, [esp + 080h]
mov ecx, edi
fstp dword ptr [esp]
push eax
call near ptr CPlaceable__getTopVector
push eax
lea ecx, [esp + 09Ch]
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea edx, [esp + 08Ch]
push edx
call near ptr CVector__Scale_0
mov edx, dword ptr [eax]
push 063h
push 1
lea ebp, [edi + 044h]
push 1
mov ecx, ebp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
push 2
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
push ebx
push edi
mov dword ptr [ecx + 8], eax
call near ptr _ZN8CCarCtrl34SetUpDriverAndPassengersForVehicleEP8CVehicleiibbi
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [esi + 014h]
add esp, 024h
push eax
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 014h]
push ecx
mov ecx, esi
call near ptr CPlaceable__SetPositionVector
mov eax, dword ptr [ebp]
lea edx, [esi + 044h]
mov dword ptr [edx], eax
mov ecx, dword ptr [ebp + 4]
mov dword ptr [edx + 4], ecx
mov eax, dword ptr [ebp + 8]
mov cl, byte ptr [esi + 036h]
and cl, 7
mov dword ptr [edx + 8], eax
mov al, byte ptr [esi + 042Ch]
or cl, 018h
mov byte ptr [esi + 036h], cl
or al, 1
push 1
mov ecx, esi
mov byte ptr [esi + 042Ch], al
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esi + 0590h]
add esp, 4
cmp eax, 9
mov ecx, esi
jne short loc_42c618
call near ptr _ZN5CBike19PlaceOnRoadProperlyEv
jmp short loc_42c61d
loc_42c618:
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
loc_42c61d:
push 1
push esi
call near ptr _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb
mov eax, dword ptr [edi + 0460h]
mov ecx, dword ptr [eax + 0478h]
mov ebx, 0800h
or ecx, ebx
mov dword ptr [eax + 0478h], ecx
mov al, byte ptr [edi + 0488h]
add esp, 8
xor ecx, ecx
test al, al
jbe short loc_42c66e
lea edx, [edi + 0464h]
loc_42c653:
mov eax, dword ptr [edx]
test eax, eax
je short loc_42c65f
or dword ptr [eax + 0478h], ebx
loc_42c65f:
movzx eax, byte ptr [edi + 0488h]
inc ecx
add edx, 4
cmp ecx, eax
jl short loc_42c653
loc_42c66e:
push 024h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 0A4h], 0
je short loc_42c69c
push 041200000h
push 0
push esi
mov ecx, eax
call near ptr _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif
jmp short loc_42c69e
loc_42c69c:
xor eax, eax
loc_42c69e:
mov ecx, dword ptr [esi + 0460h]
mov ecx, dword ptr [ecx + 047Ch]
push 0
push 4
or ebx, 0FFFFFFFFh
push eax
add ecx, 4
mov dword ptr [esp + 0B0h], ebx
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov edi, dword ptr [edi + 0460h]
push edi
lea ecx, [esp + 02Ch]
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov edi, offset _ZTV25CEventAcquaintancePedHate
mov dword ptr [esp + 028h], edi
mov edx, dword ptr [esi + 0460h]
mov word ptr [esp + 036h], 0451h
mov eax, dword ptr [edx + 047Ch]
push 0
lea ecx, [esp + 02Ch]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0ACh], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
mov al, byte ptr [esi + 042Ch]
or al, 040h
lea ecx, [esp + 028h]
mov word ptr [esi + 04A6h], 0FFh
mov byte ptr [esi + 042Ch], al
mov dword ptr [esp + 0A4h], ebx
mov dword ptr [esp + 028h], edi
call near ptr _ZN21CEventAcquaintancePedD2Ev
mov al, 1
jmp near ptr loc_42c459
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
