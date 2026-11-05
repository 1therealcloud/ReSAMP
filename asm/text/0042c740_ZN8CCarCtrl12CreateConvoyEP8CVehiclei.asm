.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__getTopVector:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile19PlaceOnRoadProperlyEv:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif:near
extern _ZN5CBike19PlaceOnRoadProperlyEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN8CCarCtrl32GetNewVehicleDependingOnCarModelEih:near
extern _ZN8CCarCtrl34SetUpDriverAndPassengersForVehicleEP8CVehicleiibbi:near
extern __ftol2:near
extern _eh_handler_42c740:near
extern _rand:near
extern fZero:byte
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858b38:byte
extern unk_858fa0:byte
extern unk_858fec:byte
public _ZN8CCarCtrl12CreateConvoyEP8CVehiclei
public loc_42c7d0
public loc_42c845
public loc_42c848
public loc_42c8be
public loc_42c904
public loc_42c91b
public loc_42c933
public loc_42c951
public loc_42ca25
public loc_42ca55
public loc_42ca5e
public loc_42cab4
public loc_42cabf
public loc_42cafc
public loc_42cafe
public loc_42cb50
public loc_42cb98
public loc_42cba0
public loc_42cbb6
.text segment byte public use32 'CODE'
_ZN8CCarCtrl12CreateConvoyEP8CVehiclei:
push -1
push offset _eh_handler_42c740
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0A4h
push ebx
push ebp
push edi
mov edi, dword ptr [esp + 0C0h]
mov dword ptr [esp + 030h], edi
xor bl, bl
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
xor ecx, ecx
cmp eax, 032h
movsx eax, word ptr [edi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 024h]
mov ax, word ptr [edi + 020h]
setg cl
xor ebp, ebp
mov dword ptr [esp + 018h], edx
mov word ptr [edi + 045Eh], ax
mov dword ptr [esp + 01Ch], ebp
add ecx, 2
cmp ecx, ebp
mov dword ptr [esp + 034h], ecx
jle near ptr loc_42cbb6
push esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_42c7d0:
movsx ecx, word ptr [edi + 022h]
push 1
push ecx
call near ptr _ZN8CCarCtrl32GetNewVehicleDependingOnCarModelEih
mov esi, eax
add esp, 8
cmp esi, ebp
je near ptr loc_42cba0
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [edi + 014h]
inc edx
cmp eax, ebp
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fld st(0)
fmul dword ptr [eax + 018h]
fld st(1)
fmul dword ptr [eax + 014h]
fstp dword ptr [esp + 014h]
fxch st(1)
fmul dword ptr [eax + 010h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 01Ch]
db 0DCh,0C0h ; fadd st(0), st(0)
fadd dword ptr ds:[unk_858fa0]
fstp dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 010h]
fstp dword ptr [esp + 070h]
je short loc_42c845
add eax, 030h
jmp short loc_42c848
loc_42c845:
lea eax, [edi + 4]
loc_42c848:
fsubr dword ptr [eax + 8]
push ebp
fld dword ptr [eax + 4]
push ebp
fsub dword ptr [esp + 01Ch]
push 1
fld dword ptr [eax]
push ebp
fsub dword ptr [esp + 080h]
push ebp
push ebp
push 1
fstp dword ptr [esp + 058h]
mov eax, dword ptr [esp + 058h]
mov dword ptr [esp + 040h], eax
fstp dword ptr [esp + 05Ch]
mov ecx, dword ptr [esp + 05Ch]
lea eax, [esp + 064h]
push eax
fstp dword ptr [esp + 064h]
mov edx, dword ptr [esp + 064h]
mov dword ptr [esp + 048h], ecx
lea ecx, [esp + 09Ch]
push ecx
mov dword ptr [esp + 050h], edx
lea edx, [esp + 048h]
push 0447A0000h
push edx
mov dword ptr [esp + 044h], 04E6E6B28h
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42c8be
mov eax, dword ptr [esp + 084h]
mov dword ptr [esp + 018h], eax
loc_42c8be:
push ebp
push ebp
push 1
push ebp
push ebp
push ebp
push 1
lea ecx, [esp + 064h]
push ecx
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 048h]
push 0C47A0000h
push eax
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
add esp, 02Ch
test al, al
je short loc_42c933
fld dword ptr [esp + 084h]
fsub dword ptr [esp + 02Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42c904
fchs
loc_42c904:
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 02Ch]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42c91b
fchs
loc_42c91b:
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_42c933
mov ecx, dword ptr [esp + 084h]
mov dword ptr [esp + 018h], ecx
loc_42c933:
fld dword ptr [esp + 018h]
mov ecx, esi
fcomp dword ptr ds:[unk_858fec]
fnstsw ax
test ah, 041h
jne short loc_42c951
mov edx, dword ptr [esi]
push 1
call dword ptr [edx]
jmp near ptr loc_42cba0
loc_42c951:
mov eax, dword ptr [esi]
call dword ptr [eax + 0D4h]
fadd dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
push ebp
push ebp
fstp dword ptr [esp + 034h]
push 1
push 1
push ebp
push ebp
push 2
lea ecx, [esp + 04Ch]
push ecx
push 1
push edx
lea eax, [esp + 04Ch]
push eax
call near ptr _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
cmp word ptr [esp + 030h], bp
jne near ptr loc_42cb98
test bl, bl
jne near ptr loc_42ca25
mov cl, byte ptr [edi + 036h]
movzx edx, byte ptr [edi + 03D0h]
and cl, 7
or cl, 018h
mov dword ptr [esp + 014h], edx
lea eax, [esp + 0A8h]
fild dword ptr [esp + 014h]
mov byte ptr [edi + 036h], cl
push eax
mov ecx, edi
fstp dword ptr [esp + 014h]
mov byte ptr [edi + 03B9h], 2
call near ptr CPlaceable__getTopVector
lea ecx, [edi + 044h]
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 8]
fld dword ptr [esp + 010h]
fmul dword ptr [eax + 4]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 010h]
fmul dword ptr [eax]
fstp dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b38]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b38]
fld dword ptr [esp + 064h]
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ecx], edx
fstp dword ptr [esp + 050h]
mov eax, dword ptr [esp + 050h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 054h]
mov edx, dword ptr [esp + 054h]
mov dword ptr [ecx + 8], edx
loc_42ca25:
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [esi + 014h]
push eax
call near ptr _ZN7CMatrixaSERKS_
fld dword ptr [esp + 02Ch]
mov eax, dword ptr [esi + 014h]
fld dword ptr [esp + 028h]
cmp eax, ebp
mov ecx, dword ptr [esp + 024h]
je short loc_42ca55
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
fstp dword ptr [edx + 034h]
mov eax, dword ptr [esi + 014h]
fstp dword ptr [eax + 038h]
jmp short loc_42ca5e
loc_42ca55:
fstp dword ptr [esi + 8]
mov dword ptr [esi + 4], ecx
fstp dword ptr [esi + 0Ch]
loc_42ca5e:
lea edx, [edi + 044h]
mov ecx, dword ptr [edx]
lea eax, [esi + 044h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov edx, dword ptr [edx + 8]
mov cl, byte ptr [esi + 036h]
mov dword ptr [eax + 8], edx
movzx eax, byte ptr [edi + 036h]
shr eax, 3
shl al, 3
and cl, 7
or cl, al
mov al, byte ptr [esi + 042Bh]
or al, 8
push esi
mov byte ptr [esi + 036h], cl
mov byte ptr [esi + 042Bh], al
call near ptr _ZN6CWorld3AddEP7CEntity
mov eax, dword ptr [esi + 0590h]
add esp, 4
cmp eax, 9
jne short loc_42cab4
mov ecx, esi
call near ptr _ZN5CBike19PlaceOnRoadProperlyEv
jmp short loc_42cabf
loc_42cab4:
cmp eax, ebp
jne short loc_42cabf
mov ecx, esi
call near ptr _ZN11CAutomobile19PlaceOnRoadProperlyEv
loc_42cabf:
mov edx, dword ptr [esp + 0C8h]
push 063h
push ebp
push 1
push ebp
push edx
push esi
call near ptr _ZN8CCarCtrl34SetUpDriverAndPassengersForVehicleEP8CVehicleiibbi
push 024h
call near ptr _ZN5CTasknwEj
add esp, 01Ch
mov dword ptr [esp + 014h], eax
cmp eax, ebp
mov dword ptr [esp + 0BCh], ebp
je short loc_42cafc
push 041200000h
push ebp
push esi
mov ecx, eax
call near ptr _ZN26CTaskComplexCarDriveWanderC2EP8CVehicleif
jmp short loc_42cafe
loc_42cafc:
xor eax, eax
loc_42cafe:
push ebp
push 4
push eax
mov eax, dword ptr [esi + 0460h]
mov ecx, dword ptr [eax + 047Ch]
add ecx, 4
mov dword ptr [esp + 0C8h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
fild dword ptr [esp + 020h]
mov cl, byte ptr [edi + 03D0h]
mov byte ptr [esi + 03D0h], cl
fsubr dword ptr [edi + 03C8h]
fst dword ptr [esi + 03C8h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42cb50
mov dword ptr [esi + 03C8h], ebp
loc_42cb50:
mov dl, byte ptr [edi + 03B9h]
mov byte ptr [esi + 03B9h], dl
mov al, byte ptr [edi + 03BAh]
mov byte ptr [esi + 03BAh], al
mov cx, word ptr [edi + 020h]
mov word ptr [esi + 020h], cx
mov dx, word ptr [edi + 045Eh]
mov ecx, dword ptr [esp + 034h]
lea eax, [esi + 041Ch]
push eax
mov word ptr [esi + 045Eh], dx
mov dword ptr [eax], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov dword ptr [esp + 034h], esi
mov bl, 1
jmp short loc_42cba0
loc_42cb98:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_42cba0:
mov eax, dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 038h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 020h], eax
jl near ptr loc_42c7d0
pop esi
loc_42cbb6:
mov ecx, dword ptr [esp + 0B0h]
pop edi
pop ebp
mov al, bl
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0B0h
ret
.text ends
end
