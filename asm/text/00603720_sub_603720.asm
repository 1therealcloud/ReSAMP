.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPotentialWalkIntoVehicle__ctor:near
extern CEventPotentialWalkIntoVehicle__dtor:near
extern CVector__MagnitudeSqr:near
extern CheckTaskGoToPOINT:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CVector12FromMultiplyERK7CMatrixRKS_:near
extern _ZNK12CTaskManager21GetSimplestActiveTaskEv:near
extern _eh_handler_603720:near
extern fMinusOne:byte
extern sub_5f5a30:near
extern sub_601d70:near
extern unk_86c8dc:byte
extern unk_86c8e0:byte
extern unk_86c8e8:byte
public sub_603720
public loc_60375e
public loc_603771
public loc_6037e9
public loc_6037ec
public loc_6037f8
public loc_6037fb
public loc_6038d0
public loc_603903
public loc_603933
public loc_603935
public loc_60394f
public loc_60395c
public loc_603991
public loc_603a15
public loc_603a17
.text segment byte public use32 'CODE'
sub_603720:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_603720
push eax
mov dword ptr fs:[0], esp
mov al, byte ptr [ecx + 8]
sub esp, 064h
test al, al
push esi
mov esi, 01F4h
jne short loc_60375e
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx], eax
mov byte ptr [ecx + 8], 1
mov al, byte ptr [ecx + 8]
test al, al
mov dword ptr [ecx + 4], esi
je near ptr loc_603a17
loc_60375e:
mov al, byte ptr [ecx + 9]
test al, al
je short loc_603771
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx], edx
mov byte ptr [ecx + 9], 0
loc_603771:
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
add eax, edx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp edx, eax
sbb al, al
inc al
test al, al
je near ptr loc_603a17
push ebp
push edi
mov edi, dword ptr [esp + 080h]
mov dword ptr [ecx], edx
mov dword ptr [ecx + 4], esi
mov byte ptr [ecx + 8], 1
mov eax, dword ptr [edi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager21GetSimplestActiveTaskEv
test eax, eax
mov dword ptr [esp + 014h], eax
je near ptr loc_603a15
push eax
call near ptr CheckTaskGoToPOINT
add esp, 4
test al, al
je near ptr loc_603a15
mov eax, dword ptr [edi + 047Ch]
mov ebp, dword ptr [eax + 0120h]
test ebp, ebp
je near ptr loc_603a15
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
je short loc_6037e9
add ecx, 030h
jmp short loc_6037ec
loc_6037e9:
lea ecx, [ebp + 4]
loc_6037ec:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6037f8
add eax, 030h
jmp short loc_6037fb
loc_6037f8:
lea eax, [edi + 4]
loc_6037fb:
fld dword ptr [eax]
push ebx
fsub dword ptr [ecx]
fstp dword ptr [esp + 040h]
fld dword ptr [eax + 4]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 044h]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
mov ecx, ebp
fstp dword ptr [esp + 048h]
call near ptr _ZN7CEntity11GetColModelEv
mov esi, dword ptr [ebp + 014h]
mov ebx, eax
push ebx
push esi
lea ecx, [esp + 03Ch]
call near ptr _ZN7CVector12FromMultiplyERK7CMatrixRKS_
add ebx, 0Ch
push ebx
push esi
lea ecx, [esp + 030h]
call near ptr _ZN7CVector12FromMultiplyERK7CMatrixRKS_
lea eax, [esi + 020h]
mov ecx, eax
mov edx, dword ptr [ecx]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 024h], ecx
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 030h]
mov dword ptr [esp + 020h], edx
fld dword ptr [esp + 020h]
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
fmul dword ptr [esp + 02Ch]
pop ebx
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fchs
fld dword ptr [eax + 8]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 0Ch]
fld dword ptr [eax + 4]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 080h]
fld dword ptr [eax]
lea eax, [ecx + 030h]
fmul dword ptr ds:[fMinusOne]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 034h]
fmul dword ptr [esp + 080h]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 030h]
faddp st(1), st(0)
fchs
fstp dword ptr [esp + 010h]
jne short loc_6038d0
lea eax, [edi + 4]
loc_6038d0:
fld dword ptr [esp + 020h]
fmul dword ptr [eax + 8]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd st(0), st(1)
fcomp dword ptr ds:[unk_86c8e8]
fnstsw ax
fstp st(0)
test ah, 5
jp short loc_603933
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_603903
lea eax, [edi + 4]
loc_603903:
fld dword ptr [esp + 080h]
fmul dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [esp + 048h]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_86c8e8]
fnstsw ax
test ah, 5
jp short loc_603933
mov al, 1
jmp short loc_603935
loc_603933:
xor al, al
loc_603935:
cmp dword ptr [ebp + 0594h], 6
jne short loc_60394f
fld dword ptr ds:[unk_86c8dc]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 080h]
jmp short loc_60395c
loc_60394f:
mov edx, dword ptr ds:[unk_86c8dc]
mov dword ptr [esp + 080h], edx
loc_60395c:
test al, al
je near ptr loc_603a15
test byte ptr [edi + 0474h], 8
jne short loc_603991
lea ecx, [esp + 03Ch]
call near ptr CVector__MagnitudeSqr
fld dword ptr [esp + 080h]
fmul dword ptr [esp + 080h]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_603a15
loc_603991:
mov eax, dword ptr [esp + 014h]
lea ecx, [esp + 080h]
push ecx
add eax, 0Ch
push ebp
push eax
push edi
mov dword ptr [esp + 090h], 0
call near ptr sub_5f5a30
add esp, 010h
test al, al
jne short loc_603a15
fld dword ptr [esp + 080h]
fcomp dword ptr ds:[unk_86c8e0]
fnstsw ax
test ah, 041h
jne short loc_603a15
mov ecx, dword ptr [edi + 047Ch]
call near ptr sub_601d70
push eax
push ebp
lea ecx, [esp + 05Ch]
call near ptr CEventPotentialWalkIntoVehicle__ctor
mov edi, dword ptr [edi + 047Ch]
push 0
lea edx, [esp + 058h]
push edx
lea ecx, [edi + 068h]
mov dword ptr [esp + 080h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 054h]
mov dword ptr [esp + 078h], 0FFFFFFFFh
call near ptr CEventPotentialWalkIntoVehicle__dtor
loc_603a15:
pop edi
pop ebp
loc_603a17:
mov ecx, dword ptr [esp + 068h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 070h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
