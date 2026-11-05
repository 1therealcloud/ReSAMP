.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN24CInformFriendsEventQueue3AddEP4CPedP6CEvent:near
extern _ZN8CPedType10GetPedFlagEi:near
extern _ZNK13CAcquaintance16GetAcquaintancesEi:near
extern _ZNK4CPed8IsPlayerEv:near
public _ZNK22CEventEditableResponse22InformRespectedFriendsEP4CPed
public loc_4b2b1a
public loc_4b2b49
public loc_4b2b79
public loc_4b2b85
public loc_4b2bcd
public loc_4b2bcf
public loc_4b2bdc
public loc_4b2c09
public loc_4b2c1e
public loc_4b2c2a
public loc_4b2c37
public loc_4b2c43
public loc_4b2c46
public loc_4b2ca4
public loc_4b2cac
public loc_4b2cbe
.text segment byte public use32 'CODE'
_ZNK22CEventEditableResponse22InformRespectedFriendsEP4CPed:
sub esp, 018h
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Ch]
test al, al
mov dword ptr [esp + 4], esi
jne short loc_4b2b1a
xor al, al
pop esi
add esp, 018h
ret 4
loc_4b2b1a:
push ebp
mov ebp, dword ptr [esp + 024h]
mov eax, dword ptr [ebp + 047Ch]
push edi
mov edi, dword ptr [eax + 0C4h]
test edi, edi
mov eax, dword ptr [eax + 0C8h]
mov dword ptr [esp + 01Ch], edi
mov dword ptr [esp + 010h], eax
jne short loc_4b2b49
pop edi
pop ebp
xor al, al
pop esi
add esp, 018h
ret 4
loc_4b2b49:
push 0
lea ecx, [ebp + 04E0h]
mov dword ptr [esp + 02Ch], 0
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [ebp + 047Ch]
xor ecx, ecx
add eax, 0130h
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], eax
jmp short loc_4b2b85
loc_4b2b79:
mov eax, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 01Ch]
mov esi, dword ptr [esp + 0Ch]
loc_4b2b85:
cmp dword ptr [esp + 028h], edi
jge near ptr loc_4b2cbe
mov edi, dword ptr [eax + ecx*4]
test edi, edi
je near ptr loc_4b2cac
mov ecx, dword ptr [ebp + 0598h]
mov eax, 6
cmp ecx, eax
jne short loc_4b2bdc
cmp dword ptr [edi + 0598h], eax
jne near ptr loc_4b2cac
push 0
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_4b2bcd
mov eax, dword ptr [eax]
jmp short loc_4b2bcf
loc_4b2bcd:
xor eax, eax
loc_4b2bcf:
mov ecx, dword ptr [eax + 02Ch]
test ecx, ecx
jne near ptr loc_4b2cac
jmp short loc_4b2c2a
loc_4b2bdc:
mov ecx, ebp
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b2c09
push 0
lea ecx, [edi + 04E0h]
call near ptr _ZNK13CAcquaintance16GetAcquaintancesEi
mov esi, eax
mov eax, dword ptr [ebp + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
add esp, 4
and eax, esi
jmp short loc_4b2c1e
loc_4b2c09:
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN8CPedType10GetPedFlagEi
mov ecx, dword ptr [esp + 024h]
add esp, 4
and eax, ecx
loc_4b2c1e:
test eax, eax
je near ptr loc_4b2cac
mov esi, dword ptr [esp + 0Ch]
loc_4b2c2a:
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_4b2c37
lea ecx, [edi + 4]
loc_4b2c37:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_4b2c43
add eax, 030h
jmp short loc_4b2c46
loc_4b2c43:
lea eax, [ebp + 4]
loc_4b2c46:
fld dword ptr [eax]
fsub dword ptr [ecx]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld dword ptr [esp + 010h]
fmul dword ptr [esp + 010h]
fcompp
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne short loc_4b2cac
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
mov esi, eax
push esi
push edi
mov word ptr [esi + 0Eh], 0C8h
mov byte ptr [esi + 0Ch], 0
call near ptr _ZN24CInformFriendsEventQueue3AddEP4CPedP6CEvent
add esp, 8
test al, al
je short loc_4b2ca4
inc dword ptr [esp + 028h]
jmp short loc_4b2cac
loc_4b2ca4:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_4b2cac:
mov ecx, dword ptr [esp + 014h]
inc ecx
cmp ecx, 010h
mov dword ptr [esp + 014h], ecx
jl near ptr loc_4b2b79
loc_4b2cbe:
mov eax, dword ptr [esp + 028h]
pop edi
test eax, eax
pop ebp
setne al
pop esi
add esp, 018h
ret 4
.text ends
end
