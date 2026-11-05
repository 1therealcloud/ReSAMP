.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__IsRoomForPedToLeaveCar:near
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern CVector__Sub:near
extern _Z16FindPlayerWantedi:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CWeapon11IsTypeMeleeEv:near
extern _ZNK8CVehicle11IsOnItsSideEv:near
extern _ZNK8CVehicle12IsUpsideDownEv:near
extern dummy_6787D0:near
extern fZero:byte
extern sub_5627d0:near
extern sub_6787a0:near
extern sub_68cf80:near
extern unk_858ca0:byte
extern unk_858fe8:byte
extern unk_87097c:byte
public CTaskComplexArrestPed__m28
public loc_68d37f
public loc_68d39f
public loc_68d3cb
public loc_68d3f4
public loc_68d3fd
public loc_68d44f
public loc_68d45e
public loc_68d461
public loc_68d4a2
public loc_68d4a4
public loc_68d4b9
public loc_68d4ff
public loc_68d524
public loc_68d533
public loc_68d536
public loc_68d577
public loc_68d579
public loc_68d58e
public loc_68d5d0
public loc_68d5e6
public loc_68d5f6
public loc_68d615
public loc_68d653
public loc_68d656
public loc_68d662
public loc_68d665
public loc_68d6ca
public loc_68d745
public loc_68d7b2
public loc_68d7bc
public loc_68d7cd
public loc_68d7e9
public loc_68d7eb
public loc_68d7f0
public loc_68d7f8
public loc_68d7f9
public loc_68d836
public loc_68d840
public loc_68d86f
.text segment byte public use32 'CODE'
CTaskComplexArrestPed__m28:
sub esp, 02Ch
push ebp
mov ebp, dword ptr [esp + 034h]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov edx, dword ptr [esi + 8]
push edi
mov dword ptr [esp + 0Ch], 0C8h
mov dword ptr [esp + 010h], edx
jne short loc_68d37f
mov dword ptr [esp + 0Ch], 0516h
jmp near ptr loc_68d7f9
loc_68d37f:
fld dword ptr [ecx + 0540h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_68d39f
mov dword ptr [esp + 0Ch], 0516h
jmp near ptr loc_68d7f9
loc_68d39f:
mov al, byte ptr [esi + 0Ch]
test al, al
je short loc_68d3cb
mov eax, dword ptr [edx]
push 0
push 1
push ebp
mov ecx, edx
call dword ptr [eax + 018h]
test al, al
je near ptr loc_68d7f9
mov edx, dword ptr [esi]
push ebp
mov ecx, esi
call dword ptr [edx + 024h]
mov dword ptr [esp + 010h], eax
jmp near ptr loc_68d7f9
loc_68d3cb:
test byte ptr [ecx + 0474h], 040h
push ebx
mov ebx, 038Bh
je short loc_68d3fd
mov eax, dword ptr [edx]
mov ecx, edx
call dword ptr [eax + 010h]
cmp eax, 044Ch
je short loc_68d3fd
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, ebx
je short loc_68d3fd
loc_68d3f4:
mov dword ptr [esp + 010h], ebx
jmp near ptr loc_68d7f8
loc_68d3fd:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02D8h
jg near ptr loc_68d5e6
je near ptr loc_68d4ff
sub eax, 02BFh
je near ptr loc_68d5f6
sub eax, 013h
jne near ptr loc_68d7f8
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov ebx, eax
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_68d44f
lea ecx, [ebp + 4]
loc_68d44f:
mov edi, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_68d45e
add eax, 030h
jmp short loc_68d461
loc_68d45e:
lea eax, [edi + 4]
loc_68d461:
push ecx
push eax
lea edx, [esp + 02Ch]
push edx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
test ebx, ebx
mov ecx, 0100h
je short loc_68d4a2
test dword ptr [edi + 046Ch], ecx
je short loc_68d4a2
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_68d4a4
mov dword ptr [esp + 010h], 033Dh
jmp near ptr loc_68d7f8
loc_68d4a2:
fstp st(0)
loc_68d4a4:
test dword ptr [edi + 046Ch], ecx
jne short loc_68d4b9
mov dword ptr [esp + 010h], 03E8h
jmp near ptr loc_68d7f8
loc_68d4b9:
mov eax, dword ptr [edi + 058Ch]
push 0
push 0Ah
push eax
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
jne near ptr loc_68d7f8
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 8
push edx
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je near ptr loc_68d7f8
mov dword ptr [esp + 010h], 02D8h
jmp near ptr loc_68d7f8
loc_68d4ff:
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov ebx, eax
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_68d524
lea ecx, [ebp + 4]
loc_68d524:
mov edi, dword ptr [esi + 010h]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_68d533
add eax, 030h
jmp short loc_68d536
loc_68d533:
lea eax, [edi + 4]
loc_68d536:
push ecx
push eax
lea ecx, [esp + 038h]
push ecx
call near ptr CVector__Sub
add esp, 0Ch
mov ecx, eax
call near ptr CVector__MagnitudeSqr
test ebx, ebx
mov ecx, 0100h
je short loc_68d577
test dword ptr [edi + 046Ch], ecx
je short loc_68d577
fcomp dword ptr ds:[unk_858fe8]
fnstsw ax
test ah, 5
jp short loc_68d579
mov dword ptr [esp + 010h], 033Dh
jmp near ptr loc_68d7f8
loc_68d577:
fstp st(0)
loc_68d579:
test dword ptr [edi + 046Ch], ecx
jne short loc_68d58e
mov dword ptr [esp + 010h], 03E8h
jmp near ptr loc_68d7f8
loc_68d58e:
mov edx, dword ptr [edi + 058Ch]
push 0
push 8
push edx
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
jne near ptr loc_68d7f8
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 058Ch]
push 0
push 0Ah
push ecx
call near ptr CCarEnterExit__IsRoomForPedToLeaveCar
add esp, 0Ch
test al, al
je short loc_68d5d0
mov dword ptr [esp + 010h], 02D2h
jmp near ptr loc_68d7f8
loc_68d5d0:
movsx edx, byte ptr [ebp + 0718h]
imul edx, edx, 01Ch
lea ecx, [edx + ebp*1 + 05A0h]
jmp near ptr loc_68d7cd
loc_68d5e6:
sub eax, 03E8h
je short loc_68d615
sub eax, 3
jne near ptr loc_68d7f8
loc_68d5f6:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
jne near ptr loc_68d7f8
mov dword ptr [esp + 010h], 03E8h
jmp near ptr loc_68d7f8
loc_68d615:
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx + 047Ch]
push 0D0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov edi, eax
test edi, edi
je near ptr loc_68d6ca
mov ecx, edi
call near ptr dummy_6787D0
test al, al
je near ptr loc_68d6ca
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_68d653
add ecx, 030h
jmp short loc_68d656
loc_68d653:
lea ecx, [eax + 4]
loc_68d656:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_68d662
add eax, 030h
jmp short loc_68d665
loc_68d662:
lea eax, [ebp + 4]
loc_68d665:
push ecx
push eax
lea ecx, [esp + 020h]
call near ptr CVector__OperatorMinus
fld dword ptr [esp + 020h]
fabs
mov dword ptr [esp + 020h], 0
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
je near ptr loc_68d3f4
lea ecx, [esp + 018h]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_87097c]
fmul dword ptr ds:[unk_87097c]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_68d3f4
push 0186A0h
mov ecx, edi
call near ptr sub_6787a0
mov dword ptr [esp + 010h], 044Ch
jmp near ptr loc_68d7f8
loc_68d6ca:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_68d7f8
mov eax, dword ptr [eax + 058Ch]
test eax, eax
je near ptr loc_68d7f8
cmp dword ptr [eax + 0590h], 5
je near ptr loc_68d7bc
mov eax, dword ptr [eax + 0594h]
cmp eax, 4
je near ptr loc_68d7bc
cmp eax, 3
je near ptr loc_68d7bc
movsx edx, byte ptr [ebp + 0718h]
imul edx, edx, 01Ch
lea ecx, [edx + ebp*1 + 05A0h]
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
jne short loc_68d745
push 2
push ebp
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr sub_5627d0
test al, al
je near ptr loc_68d7f0
loc_68d745:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [esi + 020h]
cmp ecx, dword ptr [eax + 058Ch]
je near ptr loc_68d7f8
mov eax, dword ptr [eax + 047Ch]
push 02C0h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_68d7f8
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + 058Ch]
cmp dword ptr [ecx + 0590h], 9
je short loc_68d7b2
cmp dword ptr [ecx + 0594h], 2
je short loc_68d7b2
call near ptr _ZNK8CVehicle12IsUpsideDownEv
test al, al
jne short loc_68d7f0
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 058Ch]
call near ptr _ZNK8CVehicle11IsOnItsSideEv
test al, al
jne short loc_68d7f0
mov dword ptr [esp + 010h], 02D2h
jmp short loc_68d7f8
loc_68d7b2:
mov dword ptr [esp + 010h], 02BFh
jmp short loc_68d7f8
loc_68d7bc:
movsx ecx, byte ptr [ebp + 0718h]
imul ecx, ecx, 01Ch
lea ecx, [ecx + ebp*1 + 05A0h]
loc_68d7cd:
call near ptr _ZNK7CWeapon11IsTypeMeleeEv
test al, al
je short loc_68d7f0
push 019h
mov ecx, ebp
call near ptr _ZN4CPed23DoWeHaveWeaponAvailableE11eWeaponType
test al, al
mov ecx, ebp
je short loc_68d7e9
push 019h
jmp short loc_68d7eb
loc_68d7e9:
push 016h
loc_68d7eb:
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
loc_68d7f0:
mov dword ptr [esp + 010h], 03EBh
loc_68d7f8:
pop ebx
loc_68d7f9:
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_68d840
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_68d840
push -1
call near ptr _Z16FindPlayerWantedi
mov cl, byte ptr [eax + 018h]
add esp, 4
cmp cl, 1
jne short loc_68d836
push 0
push 0
push 0
push 03F800000h
push 0
push 0C7h
mov ecx, ebp
call near ptr _ZN4CPed3SayEtjfhhh
jmp short loc_68d840
loc_68d836:
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
loc_68d840:
mov edi, dword ptr [esp + 0Ch]
cmp edi, 0C8h
je short loc_68d86f
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push ebp
call dword ptr [edx + 018h]
test al, al
je short loc_68d86f
push ebp
push edi
mov ecx, esi
call near ptr sub_68cf80
pop edi
pop esi
pop ebp
add esp, 02Ch
ret 4
loc_68d86f:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
add esp, 02Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
