.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CEvent_85B2E0__destructor:near
extern _ZN10CCullZones18CamStairsForPlayerEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN4CPed17GetLocalDirectionERK9CVector2D:near
extern _ZN4CPed18GetBikeRidingSkillEv:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_6b5a10:near
extern _findCullZoneForPoint:near
extern fAircraftMaxHeight:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_4afcf0:near
extern unk_858b8c:byte
extern unk_858cc8:byte
extern unk_858f34:byte
extern unk_862e1c:byte
extern unk_87129c:byte
extern unk_8712a0:byte
extern unk_8712a4:byte
extern unk_8712a8:byte
extern unk_8712ac:byte
extern unk_8712b0:byte
extern unk_8712b4:byte
extern unk_8712b8:byte
extern unk_8712bc:byte
extern unk_8712c0:byte
extern unk_8712c4:byte
extern unk_8712c8:byte
extern unk_8712cc:byte
extern unk_8712d0:byte
extern unk_8712d4:byte
public _ZN5CBike19DamageKnockOffRiderEP8CVehicleftP7CEntityR7CVectorS5_
public loc_6b5a77
public loc_6b5a98
public loc_6b5aa6
public loc_6b5b1d
public loc_6b5b75
public loc_6b5b7d
public loc_6b5b95
public loc_6b5b9f
public loc_6b5bc2
public loc_6b5be9
public loc_6b5c16
public loc_6b5c20
public loc_6b5c65
public loc_6b5c92
public loc_6b5ca7
public loc_6b5cd1
public loc_6b5ce6
public loc_6b5d66
public loc_6b5daa
public loc_6b5dca
public loc_6b5dec
public loc_6b5e86
public loc_6b5ea1
public loc_6b5f07
public loc_6b5f22
.text segment byte public use32 'CODE'
_ZN5CBike19DamageKnockOffRiderEP8CVehicleftP7CEntityR7CVectorS5_:
push -1
push offset _eh_handler_6b5a10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 090h
fld dword ptr [esp + 0A4h]
push esi
push edi
mov edi, dword ptr [esp + 0A8h]
fdiv dword ptr [edi + 08Ch]
mov al, byte ptr [edi + 036h]
test al, 0F8h
mov ecx, dword ptr [edi + 0460h]
fmul dword ptr ds:[fAircraftMaxHeight]
fstp dword ptr [esp + 8]
jne short loc_6b5a77
test ecx, ecx
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858f34]
fstp dword ptr [esp + 8]
je short loc_6b5aa6
call near ptr _ZN4CPed18GetBikeRidingSkillEv
fmul dword ptr ds:[unk_858b8c]
jmp short loc_6b5a98
loc_6b5a77:
test ecx, ecx
je short loc_6b5aa6
mov eax, dword ptr [ecx + 0474h]
and eax, 018000000h
cmp eax, 010000000h
je short loc_6b5aa6
call near ptr _ZN4CPed18GetBikeRidingSkillEv
fmul dword ptr ds:[unk_858cc8]
loc_6b5a98:
fsubr dword ptr ds:[fOne]
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 8]
loc_6b5aa6:
mov ecx, dword ptr [edi + 0460h]
test ecx, ecx
je near ptr loc_6b5f22
cmp dword ptr [ecx + 0530h], 032h
jne near ptr loc_6b5f22
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_87129c]
fnstsw ax
test ah, 041h
jne near ptr loc_6b5f22
mov ecx, dword ptr [ecx + 047Ch]
add ecx, 4
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je short loc_6b5b1d
mov ecx, dword ptr [edi + 0460h]
mov eax, dword ptr [ecx + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 03FEh
jne short loc_6b5b1d
mov eax, dword ptr [edi + 0460h]
cmp dword ptr [eax + 0598h], 6
jne near ptr loc_6b5f22
loc_6b5b1d:
mov edx, dword ptr [edi + 014h]
mov esi, dword ptr [esp + 0BCh]
fld dword ptr [edx + 014h]
fmul dword ptr [esi + 4]
fld dword ptr [edx + 018h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [edx + 010h]
fmul dword ptr [esi]
faddp st(1), st(0)
fabs
fcomp dword ptr ds:[unk_862e1c]
fnstsw ax
test ah, 041h
jne short loc_6b5b95
fld dword ptr [esi + 4]
fadd dword ptr [esi]
fmul dword ptr ds:[fZero]
fadd dword ptr [esi + 8]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
je short loc_6b5b75
fcom dword ptr ds:[unk_862e1c]
fnstsw ax
test ah, 5
jp short loc_6b5b7d
loc_6b5b75:
fstp st(0)
fld dword ptr ds:[fZero]
loc_6b5b7d:
fld dword ptr ds:[unk_8712a8]
fmul st(0), st(1)
fmul st(0), st(1)
fadd dword ptr ds:[unk_8712ac]
fstp dword ptr [esp + 0Ch]
fstp st(0)
jmp short loc_6b5b9f
loc_6b5b95:
mov ecx, dword ptr ds:[unk_8712ac]
mov dword ptr [esp + 0Ch], ecx
loc_6b5b9f:
fld dword ptr [edx + 028h]
mov eax, dword ptr ds:[unk_8712b8]
fcomp dword ptr ds:[fZero]
mov dword ptr [esp + 014h], eax
fnstsw ax
test ah, 5
jp short loc_6b5bc2
mov ecx, dword ptr ds:[unk_8712bc]
mov dword ptr [esp + 0Ch], ecx
loc_6b5bc2:
cmp word ptr [edi + 022h], 01D4h
mov eax, dword ptr ds:[unk_8712b4]
mov dword ptr [esp + 010h], eax
jne short loc_6b5be9
fld dword ptr ds:[unk_8712c4]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_8712c8]
jmp short loc_6b5c16
loc_6b5be9:
cmp dword ptr [edi + 0594h], 2
jne short loc_6b5c20
fld dword ptr ds:[unk_8712d4]
fmul dword ptr ds:[unk_8712b8]
fstp dword ptr [esp + 014h]
fld dword ptr ds:[unk_8712cc]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
fld dword ptr ds:[unk_8712d0]
loc_6b5c16:
fmul dword ptr ds:[unk_8712b4]
fstp dword ptr [esp + 010h]
loc_6b5c20:
mov ecx, dword ptr [edi + 0460h]
test ecx, ecx
je short loc_6b5c65
fld dword ptr [edx + 014h]
fmul dword ptr [esi + 4]
fld dword ptr [edx + 018h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [edx + 010h]
fmul dword ptr [esi]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b5c65
call near ptr _ZN4CPed18GetBikeRidingSkillEv
fmul dword ptr ds:[unk_858cc8]
fsubr dword ptr ds:[fOne]
fmul dword ptr [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
loc_6b5c65:
mov ecx, dword ptr [edi + 014h]
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 028h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [esi]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_6b5c92
fld dword ptr ds:[fZero]
jmp short loc_6b5ca7
loc_6b5c92:
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 028h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [esi]
faddp st(1), st(0)
loc_6b5ca7:
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 028h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [esi]
fmul dword ptr [ecx + 020h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6b5cd1
fld dword ptr ds:[fZero]
jmp short loc_6b5ce6
loc_6b5cd1:
fld dword ptr [ecx + 024h]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 028h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [esi]
faddp st(1), st(0)
loc_6b5ce6:
fld dword ptr [ecx + 014h]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 018h]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [ecx + 010h]
fmul dword ptr [esi]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [esi + 4]
fld dword ptr [ecx + 8]
fmul dword ptr [esi + 8]
faddp st(1), st(0)
fld dword ptr [ecx]
mov ecx, dword ptr [edi + 0460h]
fmul dword ptr [esi]
faddp st(1), st(0)
fabs
fstp dword ptr [esp + 01Ch]
fabs
fmul dword ptr [esp + 0Ch]
fxch st(2)
fmul dword ptr [esp + 010h]
faddp st(2), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_8712b0]
faddp st(2), st(0)
fmul dword ptr [esp + 014h]
fsubp st(1), st(0)
fmul dword ptr [esp + 8]
fstp dword ptr [esp + 8]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_6b5d66
call near ptr _ZN10CCullZones18CamStairsForPlayerEv
test al, al
je short loc_6b5d66
call near ptr _findCullZoneForPoint
test eax, eax
je short loc_6b5d66
mov dword ptr [esp + 8], 0
loc_6b5d66:
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_8712a0]
fnstsw ax
test ah, 041h
je short loc_6b5daa
mov ecx, dword ptr [edi + 0460h]
mov edx, dword ptr [ecx + 0474h]
and edx, 018000000h
cmp edx, 018000000h
jne near ptr loc_6b5f22
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_8712a4]
fnstsw ax
test ah, 041h
jne near ptr loc_6b5f22
loc_6b5daa:
mov ecx, dword ptr [edi + 0460h]
test ecx, ecx
je short loc_6b5dca
mov eax, dword ptr [ecx + 0474h]
and eax, 018000000h
cmp eax, 08000000h
je near ptr loc_6b5f22
loc_6b5dca:
mov eax, dword ptr [edi + 0464h]
test eax, eax
je short loc_6b5dec
mov edx, dword ptr [eax + 0474h]
and edx, 018000000h
cmp edx, 08000000h
je near ptr loc_6b5f22
loc_6b5dec:
test ecx, ecx
fld dword ptr [esi + 4]
fmul dword ptr ds:[fMinusOne]
push ebx
fld dword ptr [esi]
push ebp
fmul dword ptr ds:[fMinusOne]
mov ebp, dword ptr [esp + 0B4h]
mov ebx, 0FFFFFFF6h
fstp dword ptr [esp + 01Ch]
fstp dword ptr [esp + 020h]
je short loc_6b5e86
lea eax, [esp + 01Ch]
push eax
call near ptr _ZN4CPed17GetLocalDirectionERK9CVector2D
fld dword ptr ds:[unk_8712c0]
fmul dword ptr [esp + 010h]
push 0
push 1
push 0
push 0
mov ebx, eax
push ebx
push 031h
push ecx
fstp dword ptr [esp]
push ebp
push esi
lea ecx, [edi + 044h]
push ecx
push edi
lea ecx, [esp + 054h]
call near ptr sub_4afcf0
mov edx, dword ptr [edi + 0460h]
mov eax, dword ptr [edx + 047Ch]
push 0
lea ecx, [esp + 02Ch]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0B0h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 028h]
mov dword ptr [esp + 0A8h], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
loc_6b5e86:
mov ecx, dword ptr [edi + 0464h]
test ecx, ecx
je short loc_6b5f07
cmp ebx, -0Ah
jne short loc_6b5ea1
lea edx, [esp + 01Ch]
push edx
call near ptr _ZN4CPed17GetLocalDirectionERK9CVector2D
mov ebx, eax
loc_6b5ea1:
fld dword ptr ds:[unk_8712c0]
push 0
fmul dword ptr [esp + 014h]
push 0
push 0
push 0
push ebx
push 031h
push ecx
fstp dword ptr [esp]
push ebp
push esi
lea eax, [edi + 044h]
push eax
push edi
lea ecx, [esp + 090h]
call near ptr sub_4afcf0
mov ecx, dword ptr [edi + 0464h]
mov eax, dword ptr [ecx + 047Ch]
push 0
lea edx, [esp + 068h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 0B0h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 064h]
mov dword ptr [esp + 0A8h], 0FFFFFFFFh
call near ptr _CEvent_85B2E0__destructor
loc_6b5f07:
pop ebp
pop ebx
pop edi
mov al, 1
pop esi
mov ecx, dword ptr [esp + 090h]
mov dword ptr fs:[0], ecx
add esp, 09Ch
ret
loc_6b5f22:
mov ecx, dword ptr [esp + 098h]
pop edi
xor al, al
pop esi
mov dword ptr fs:[0], ecx
add esp, 09Ch
ret
db 090h,090h,090h,090h,090h
.text ends
end
