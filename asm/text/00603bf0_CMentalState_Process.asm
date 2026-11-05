.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventSexyPed__ctor:near
extern CEventSexyPed__dtor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _eh_handler_603bf0:near
extern fZero:byte
extern g_InterestingEvents:byte
extern unk_859aa4:byte
public CMentalState?Process
public loc_603c30
public loc_603c43
public loc_603c86
public loc_603ca0
public loc_603ca3
public loc_603cc2
public loc_603d11
public loc_603d14
public loc_603d8c
public loc_603df4
public loc_603e55
public loc_603e57
.text segment byte public use32 'CODE'
CMentalState?Process:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_603bf0
push eax
mov dword ptr fs:[0], esp
sub esp, 038h
push edi
mov edi, ecx
mov al, byte ptr [edi + 8]
test al, al
mov edx, 01F4h
jne short loc_603c30
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edi], eax
mov byte ptr [edi + 8], 1
mov al, byte ptr [edi + 8]
test al, al
mov dword ptr [edi + 4], edx
je near ptr loc_603e57
loc_603c30:
mov al, byte ptr [edi + 9]
test al, al
je short loc_603c43
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [edi], ecx
mov byte ptr [edi + 9], 0
loc_603c43:
mov ecx, dword ptr [edi]
mov eax, dword ptr [edi + 4]
add eax, ecx
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, eax
sbb al, al
inc al
test al, al
je near ptr loc_603e57
push ebx
push ebp
mov ebp, dword ptr [esp + 054h]
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov byte ptr [edi + 8], 1
mov al, byte ptr [ebp + 0484h]
cmp al, 2
je short loc_603c86
mov eax, dword ptr [ebp + 046Ch]
test ah, 1
jne near ptr loc_603e55
loc_603c86:
mov eax, dword ptr [ebp + 014h]
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 0Ch], 0501502F9h
je short loc_603ca0
add eax, 030h
jmp short loc_603ca3
loc_603ca0:
lea eax, [ebp + 4]
loc_603ca3:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 038h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 03Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 040h], eax
cmp dword ptr [esp + 05Ch], ebx
jle near ptr loc_603e55
push esi
loc_603cc2:
mov ecx, dword ptr [esp + 05Ch]
mov esi, dword ptr [ecx + ebx*4]
test esi, esi
je near ptr loc_603df4
cmp dword ptr [esi + 0598h], 5
jne near ptr loc_603df4
mov edx, dword ptr [esi + 059Ch]
mov eax, dword ptr [ebp + 059Ch]
mov cl, byte ptr [edx + 027h]
cmp cl, byte ptr [eax + 027h]
jle near ptr loc_603df4
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_603df4
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_603d11
add eax, 030h
jmp short loc_603d14
loc_603d11:
lea eax, [esi + 4]
loc_603d14:
mov edx, dword ptr [eax]
mov dword ptr [esp + 030h], edx
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 03Ch]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 034h], ecx
mov edx, dword ptr [eax + 8]
fstp dword ptr [esp + 018h]
mov dword ptr [esp + 038h], edx
fld dword ptr [esp + 034h]
fsub dword ptr [esp + 040h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 038h]
fsub dword ptr [esp + 044h]
fst dword ptr [esp + 020h]
fmul dword ptr [esp + 020h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [esp + 01Ch]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 018h]
faddp st(1), st(0)
fst dword ptr [esp + 058h]
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 5
jp short loc_603df4
mov eax, dword ptr [ebp + 0480h]
test eax, eax
je short loc_603d8c
push esi
push 9
mov ecx, offset g_InterestingEvents
call near ptr _ZN18CInterestingEvents3AddENS_5ETypeEP7CEntity
loc_603d8c:
fld dword ptr [esp + 058h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_603df4
mov eax, dword ptr [ebp + 014h]
fld dword ptr [esp + 020h]
fmul dword ptr [eax + 018h]
fld dword ptr [esp + 01Ch]
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_603df4
push 0
push 0
push 0
push 1
push 0
push 0
push 1
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 05Ch]
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je short loc_603df4
mov edx, dword ptr [esp + 058h]
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 010h], edx
loc_603df4:
mov eax, dword ptr [esp + 060h]
inc ebx
cmp ebx, eax
jl near ptr loc_603cc2
mov eax, dword ptr [esp + 014h]
test eax, eax
pop esi
je short loc_603e55
push eax
lea ecx, [esp + 018h]
call near ptr CEventSexyPed__ctor
mov eax, dword ptr [ebp + 047Ch]
push 0
lea ecx, [esp + 018h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 054h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
lea ecx, [esp + 014h]
mov dword ptr [edi], edx
mov dword ptr [edi + 4], 0BB8h
mov byte ptr [edi + 8], 1
mov dword ptr [esp + 04Ch], 0FFFFFFFFh
call near ptr CEventSexyPed__dtor
loc_603e55:
pop ebp
pop ebx
loc_603e57:
mov ecx, dword ptr [esp + 03Ch]
pop edi
mov dword ptr fs:[0], ecx
add esp, 044h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
