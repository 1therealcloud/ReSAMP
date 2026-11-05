.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventFireNearby__ctor:near
extern CEventFireNearby__dtor:near
extern CEventPotentialWalkIntoFire__ctor:near
extern CEventPotentialWalkIntoFire__dtor:near
extern CheckTaskGoToPOINT:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CFireManager15FindNearestFireERK7CVectorbb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _eh_handler_603e70:near
extern gFireManager:byte
extern unk_858ca0:byte
extern unk_86c918:byte
extern unk_86c91c:byte
public sub_603e70
public loc_603eac
public loc_603ebf
public loc_603f18
public loc_603f20
public loc_603f3c
public loc_603f3f
public loc_603f64
public loc_603f67
public loc_603ffd
public loc_6040a9
public loc_6040ac
.text segment byte public use32 'CODE'
sub_603e70:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_603e70
push eax
mov dword ptr fs:[0], esp
mov al, byte ptr [ecx + 8]
sub esp, 05Ch
test al, al
jne short loc_603eac
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx], eax
mov byte ptr [ecx + 8], 1
mov al, byte ptr [ecx + 8]
test al, al
mov dword ptr [ecx + 4], 0
je near ptr loc_6040ac
loc_603eac:
mov al, byte ptr [ecx + 9]
test al, al
je short loc_603ebf
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx], edx
mov byte ptr [ecx + 9], 0
loc_603ebf:
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
add eax, edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp edx, eax
sbb al, al
inc al
test al, al
je near ptr loc_6040ac
push ebp
push esi
mov esi, dword ptr [esp + 074h]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], 064h
mov byte ptr [ecx + 8], 1
mov eax, dword ptr [esi + 047Ch]
push edi
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edi, eax
test edi, edi
je short loc_603f18
push edi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_603f18
mov ecx, dword ptr [edi + 8]
mov dword ptr [esp + 078h], ecx
jmp short loc_603f20
loc_603f18:
mov dword ptr [esp + 078h], 1
loc_603f20:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov ebp, eax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_603f3c
add eax, 030h
jmp short loc_603f3f
loc_603f3c:
lea eax, [esi + 4]
loc_603f3f:
push 0
push 0
push eax
mov ecx, offset gFireManager
call near ptr _ZN12CFireManager15FindNearestFireERK7CVectorbb
mov edi, eax
test edi, edi
je near ptr loc_603ffd
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_603f64
add eax, 030h
jmp short loc_603f67
loc_603f64:
lea eax, [esi + 4]
loc_603f67:
fld dword ptr [edi + 4]
lea ecx, [edi + 4]
fsub dword ptr [eax]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fst dword ptr [esp + 0Ch]
fstp st(2)
fstp st(0)
fld dword ptr ds:[unk_86c918]
fmul dword ptr ds:[unk_86c918]
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_603ffd
fld dword ptr [esp + 018h]
fabs
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_603ffd
push ecx
lea ecx, [esp + 020h]
call near ptr CEventFireNearby__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 020h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 078h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 070h], 0FFFFFFFFh
call near ptr CEventFireNearby__dtor
loc_603ffd:
test ebp, ebp
je near ptr loc_6040a9
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 010h]
cmp eax, 0202h
je near ptr loc_6040a9
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
je short loc_6040a9
push eax
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_6040a9
test edi, edi
je short loc_6040a9
fld dword ptr ds:[unk_86c91c]
fmul dword ptr ds:[unk_86c91c]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_6040a9
fld dword ptr [esp + 018h]
fabs
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_6040a9
mov ecx, dword ptr [esp + 078h]
mov edx, dword ptr [edi + 01Ch]
push ecx
push edx
add edi, 4
push edi
lea ecx, [esp + 048h]
call near ptr CEventPotentialWalkIntoFire__ctor
mov esi, dword ptr [esi + 047Ch]
push 0
lea eax, [esp + 040h]
push eax
lea ecx, [esi + 068h]
mov dword ptr [esp + 078h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 070h], 0FFFFFFFFh
call near ptr CEventPotentialWalkIntoFire__dtor
loc_6040a9:
pop edi
pop esi
pop ebp
loc_6040ac:
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr fs:[0], ecx
add esp, 068h
ret 4
db 090h,090h,090h
.text ends
end
