.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPotentialWalkIntoPed__ctor:near
extern CEventPotentialWalkIntoPed__dtor:near
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern CVector__Scale_0:near
extern CheckTaskGoToPOINT:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _eh_handler_606580:near
extern dotProduct:near
extern dummy_4EEA80:near
extern fZero:byte
extern sub_4100e0:near
extern sub_601d70:near
extern unk_86c8c0:byte
extern unk_86cd90:byte
extern unk_86cd94:byte
extern unk_86cd98:byte
public sub_606580
public loc_606630
public loc_606669
public loc_606676
public loc_6066b1
public loc_6066d5
public loc_6066d8
public loc_606719
public loc_60671b
public loc_60682c
public loc_606878
public loc_60687a
.text segment byte public use32 'CODE'
sub_606580:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_606580
push eax
mov eax, dword ptr [esp + 014h]
mov dword ptr fs:[0], esp
sub esp, 06Ch
test eax, eax
je near ptr loc_60687a
push esi
push edi
mov edi, dword ptr [esp + 084h]
test byte ptr [edi + 01Ch], 1
je near ptr loc_606878
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov esi, eax
test esi, esi
je near ptr loc_606878
push esi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je near ptr loc_606878
mov ecx, dword ptr [edi + 047Ch]
call near ptr sub_601d70
cmp eax, 1
je near ptr loc_606878
mov eax, dword ptr [edi + 047Ch]
fld dword ptr ds:[unk_86c8c0]
fmul dword ptr ds:[unk_86c8c0]
add esi, 0Ch
mov dword ptr [esp + 010h], eax
xor eax, eax
push ebx
fstp dword ptr [esp + 08Ch]
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 088h], eax
push ebp
jmp short loc_606630
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_606630:
mov ecx, dword ptr [esp + 018h]
mov ebx, dword ptr [ecx + eax*4 + 0130h]
test ebx, ebx
je near ptr loc_60671b
mov ecx, ebx
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_60671b
test byte ptr [ebx + 01Ch], 1
je near ptr loc_60671b
mov esi, dword ptr [edi + 014h]
test esi, esi
lea ecx, [esi + 030h]
jne short loc_606669
lea ecx, [edi + 4]
loc_606669:
mov ebp, dword ptr [ebx + 014h]
test ebp, ebp
lea eax, [ebp + 030h]
jne short loc_606676
lea eax, [ebx + 4]
loc_606676:
push ecx
push eax
lea ecx, [esp + 024h]
call near ptr CVector__OperatorMinus
fld dword ptr [esp + 020h]
fmul dword ptr [esi + 014h]
fld dword ptr [esp + 024h]
fmul dword ptr [esi + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr [esi + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_60671b
test ebp, ebp
lea eax, [ebp + 030h]
jne short loc_6066b1
lea eax, [ebx + 4]
loc_6066b1:
push 0FFh
push 0
push 0
push eax
push 03F333333h
lea ecx, [esp + 054h]
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6066d5
add eax, 030h
jmp short loc_6066d8
loc_6066d5:
lea eax, [edi + 4]
loc_6066d8:
lea edx, [esp + 028h]
push edx
mov edx, dword ptr [esp + 018h]
lea ecx, [esp + 038h]
push ecx
push edx
push eax
lea ecx, [esp + 050h]
call near ptr sub_4100e0
test al, al
je short loc_60671b
lea ecx, [esp + 01Ch]
call near ptr CVector__MagnitudeSqr
fcom dword ptr [esp + 090h]
fnstsw ax
test ah, 5
jp short loc_606719
fstp dword ptr [esp + 090h]
mov dword ptr [esp + 010h], ebx
jmp short loc_60671b
loc_606719:
fstp st(0)
loc_60671b:
mov eax, dword ptr [esp + 08Ch]
inc eax
cmp eax, 010h
mov dword ptr [esp + 08Ch], eax
jl near ptr loc_606630
mov esi, dword ptr [esp + 010h]
test esi, esi
pop ebp
pop ebx
je near ptr loc_606878
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je near ptr loc_60682c
push eax
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je near ptr loc_60682c
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [edi + 014h]
add eax, 010h
push eax
add ecx, 010h
push ecx
call near ptr dotProduct
fcomp dword ptr ds:[unk_86cd98]
add esp, 8
fnstsw ax
test ah, 1
jne near ptr loc_60682c
push 042480000h
lea eax, [edi + 044h]
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr CVector__Scale_0
push 042480000h
lea edx, [esi + 044h]
push edx
lea eax, [esp + 034h]
push eax
call near ptr CVector__Scale_0
add esp, 018h
lea ecx, [esp + 014h]
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 028h], 0
call near ptr CVector__MagnitudeSqr
fstp dword ptr [esp + 010h]
lea ecx, [esp + 020h]
call near ptr CVector__MagnitudeSqr
fadd dword ptr ds:[unk_86cd94]
fstp dword ptr [esp + 084h]
fld dword ptr [esp + 088h]
fcomp dword ptr ds:[unk_86cd90]
fnstsw ax
test ah, 041h
jne short loc_60682c
mov ecx, dword ptr [esp + 084h]
push 03C23D70Ah
push 0
push ecx
call near ptr dummy_4EEA80
add esp, 0Ch
test al, al
jne short loc_60682c
fld dword ptr [esp + 084h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_606878
loc_60682c:
mov ecx, dword ptr [edi + 047Ch]
call near ptr sub_601d70
mov edx, dword ptr [esp + 0Ch]
push eax
push edx
push esi
lea ecx, [esp + 058h]
call near ptr CEventPotentialWalkIntoPed__ctor
mov edi, dword ptr [edi + 047Ch]
push 0
lea eax, [esp + 050h]
push eax
lea ecx, [edi + 068h]
mov dword ptr [esp + 084h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 07Ch], 0FFFFFFFFh
call near ptr CEventPotentialWalkIntoPed__dtor
loc_606878:
pop edi
pop esi
loc_60687a:
mov ecx, dword ptr [esp + 06Ch]
mov dword ptr fs:[0], ecx
add esp, 078h
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
