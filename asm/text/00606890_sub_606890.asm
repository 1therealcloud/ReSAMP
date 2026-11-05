.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CObjectScanner@@QAE@XZ:near
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern CVector__Sub:near
extern CheckTaskGoToPOINT:near
extern _CEvent_85AF18__constructor:near
extern _CEvent_85AF18__destructor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN14CEntityScanner5ClearEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CEntity14GetBoundCentreEv:near
extern _ZTV14CEntityScanner:byte
extern _eh_handler_606890:near
extern fOne:byte
extern sub_5f2f00:near
extern sub_5f5a30:near
extern sub_5fff30:near
extern unk_86c8fc:byte
extern unk_86c900:byte
public sub_606890
public loc_6068d1
public loc_6068e4
public loc_606935
public loc_60693a
public loc_6069da
public loc_6069e6
public loc_6069e9
public loc_606a39
public loc_606a4b
public loc_606a4e
public loc_606afe
public loc_606b01
public loc_606b60
public loc_606b7c
public loc_606b7e
.text segment byte public use32 'CODE'
sub_606890:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_606890
push eax
mov dword ptr fs:[0], esp
mov al, byte ptr [ecx + 8]
sub esp, 094h
test al, al
push esi
mov esi, 01F4h
jne short loc_6068d1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx], eax
mov byte ptr [ecx + 8], 1
mov al, byte ptr [ecx + 8]
test al, al
mov dword ptr [ecx + 4], esi
je near ptr loc_606b7e
loc_6068d1:
mov al, byte ptr [ecx + 9]
test al, al
je short loc_6068e4
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx], edx
mov byte ptr [ecx + 9], 0
loc_6068e4:
mov eax, dword ptr [ecx + 4]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push ebp
add eax, dword ptr [ecx]
cmp edx, eax
sbb al, al
inc al
test al, al
push edi
je near ptr loc_606b7c
mov dword ptr [ecx + 4], esi
mov esi, dword ptr [esp + 0B0h]
mov dword ptr [ecx], edx
mov byte ptr [ecx + 8], 1
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edi, eax
test edi, edi
je short loc_606935
push edi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je short loc_606935
mov edi, dword ptr [edi + 8]
jmp short loc_60693a
loc_606935:
mov edi, 1
loc_60693a:
mov ecx, esi
mov dword ptr [esp + 010h], edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_606b7c
cmp edi, 1
je near ptr loc_606b7c
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
mov edi, eax
test edi, edi
je near ptr loc_606b7c
push edi
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je near ptr loc_606b7c
lea ecx, [esp + 050h]
call near ptr ??0CObjectScanner@@QAE@XZ
push esi
lea ecx, [esp + 054h]
mov dword ptr [esp + 0ACh], 0
call near ptr sub_5fff30
mov ebp, dword ptr [esp + 09Ch]
test ebp, ebp
je near ptr loc_606b60
mov eax, dword ptr [ebp + 0140h]
test ah, 4
jne near ptr loc_606b60
test al, 1
jne near ptr loc_606b60
test byte ptr [ebp + 01Ch], 1
je near ptr loc_606b60
mov eax, dword ptr [ebp + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_6069da
lea ecx, [ebp + 4]
loc_6069da:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6069e6
add eax, 030h
jmp short loc_6069e9
loc_6069e6:
lea eax, [esi + 4]
loc_6069e9:
push ecx
push eax
lea ecx, [esp + 01Ch]
call near ptr CVector__OperatorMinus
lea ecx, [esp + 014h]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_86c8fc]
fmul dword ptr ds:[unk_86c8fc]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_606b60
lea ecx, [esp + 014h]
push ecx
mov ecx, ebp
add edi, 0Ch
call near ptr _ZNK7CEntity14GetBoundCentreEv
mov edx, dword ptr [eax + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 0Ch], edx
lea ecx, [eax + 030h]
jne short loc_606a39
lea ecx, [esi + 4]
loc_606a39:
test eax, eax
fld dword ptr [ecx + 8]
fsub dword ptr ds:[fOne]
je short loc_606a4b
add eax, 030h
jmp short loc_606a4e
loc_606a4b:
lea eax, [esi + 4]
loc_606a4e:
fld dword ptr [eax + 8]
movsx eax, word ptr [ebp + 022h]
fadd dword ptr ds:[fOne]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov eax, ecx
fstp dword ptr [esp + 024h]
fld dword ptr [ecx + 024h]
fld dword ptr [esp + 0Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 020h]
fstp st(0)
fld dword ptr [eax + 024h]
fadd dword ptr [esp + 0Ch]
fxch st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
je near ptr loc_606b60
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jnp near ptr loc_606b60
lea ecx, [esp + 0Ch]
push ecx
push ebp
push edi
push esi
mov dword ptr [esp + 01Ch], 0
call near ptr sub_5f5a30
add esp, 010h
test al, al
jne near ptr loc_606b60
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[unk_86c900]
fnstsw ax
test ah, 041h
jne near ptr loc_606b60
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 03F400000h
je short loc_606afe
add eax, 030h
jmp short loc_606b01
loc_606afe:
lea eax, [esi + 4]
loc_606b01:
push ebp
push edi
lea edx, [esp + 01Ch]
push edx
push eax
lea eax, [esp + 054h]
push eax
call near ptr CVector__Sub
add esp, 0Ch
push eax
call near ptr sub_5f2f00
add esp, 0Ch
test al, al
jne short loc_606b60
mov ecx, dword ptr [esp + 010h]
push ecx
push ebp
lea ecx, [esp + 030h]
call near ptr _CEvent_85AF18__constructor
mov esi, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 02Ch]
push edx
lea ecx, [esi + 068h]
mov byte ptr [esp + 0B0h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 028h]
mov byte ptr [esp + 0A8h], 0
call near ptr _CEvent_85AF18__destructor
loc_606b60:
lea ecx, [esp + 050h]
mov dword ptr [esp + 0A8h], 0FFFFFFFFh
mov dword ptr [esp + 050h], offset _ZTV14CEntityScanner
call near ptr _ZN14CEntityScanner5ClearEv
loc_606b7c:
pop edi
pop ebp
loc_606b7e:
mov ecx, dword ptr [esp + 098h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 0A0h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
