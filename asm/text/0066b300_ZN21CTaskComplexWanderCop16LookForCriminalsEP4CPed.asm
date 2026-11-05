.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPedToChase__ctor:near
extern CEventPedToChase__dtor:near
extern CEventPedToFlee__ctor:near
extern CEventPedToFlee__dtor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _eh_handler_66b300:near
extern fZero:byte
extern unk_86fce8:byte
public _ZN21CTaskComplexWanderCop16LookForCriminalsEP4CPed
public loc_66b32e
public loc_66b331
public loc_66b341
public loc_66b369
public loc_66b37b
public loc_66b3c4
public loc_66b4c4
public loc_66b4ca
public loc_66b4d9
.text segment byte public use32 'CODE'
_ZN21CTaskComplexWanderCop16LookForCriminalsEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_66b300
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push ebx
push ebp
mov ebp, dword ptr [esp + 040h]
mov eax, dword ptr [ebp + 014h]
test eax, eax
push esi
push edi
mov edi, ecx
je short loc_66b32e
add eax, 030h
jmp short loc_66b331
loc_66b32e:
lea eax, [ebp + 4]
loc_66b331:
mov ecx, dword ptr [ebp + 047Ch]
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 010h], ecx
xor eax, eax
loc_66b341:
mov edx, dword ptr [esp + 010h]
mov esi, dword ptr [edx + eax*4 + 0130h]
inc eax
test esi, esi
mov dword ptr [esp + 014h], eax
je near ptr loc_66b4ca
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
jl short loc_66b369
cmp eax, 010h
jle short loc_66b37b
loc_66b369:
cmp eax, 014h
jne near ptr loc_66b4ca
cmp esi, dword ptr [edi + 040h]
je near ptr loc_66b4ca
loc_66b37b:
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je near ptr loc_66b4ca
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
mov ebx, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp ebx, eax
jne near ptr loc_66b4ca
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_66b3c4
lea ecx, [esi + 4]
loc_66b3c4:
mov edx, dword ptr [esp + 048h]
fld dword ptr [ecx]
fsub dword ptr [edx]
fld dword ptr [ecx + 4]
fsub dword ptr [edx + 4]
fld dword ptr [ecx + 8]
fsub dword ptr [edx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld dword ptr ds:[unk_86fce8]
fmul dword ptr ds:[unk_86fce8]
fcompp
fnstsw ax
test ah, 041h
jne near ptr loc_66b4c4
mov eax, dword ptr [ebp + 014h]
fmul dword ptr [eax + 018h]
fxch st(1)
fmul dword ptr [eax + 014h]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_66b4ca
push 0
push 0
push 0
push 1
push 0
push 0
push 1
push ecx
push edx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
je near ptr loc_66b4ca
push esi
lea ecx, [esp + 02Ch]
call near ptr CEventPedToChase__ctor
mov eax, dword ptr [ebp + 047Ch]
push 0
lea ecx, [esp + 02Ch]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 048h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
push ebp
lea ecx, [esp + 01Ch]
call near ptr CEventPedToFlee__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 01Ch]
push edx
lea ecx, [eax + 068h]
mov byte ptr [esp + 048h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 07530h
lea ecx, [esp + 018h]
mov dword ptr [edi + 038h], eax
mov dword ptr [edi + 040h], esi
mov byte ptr [esp + 040h], 0
call near ptr CEventPedToFlee__dtor
lea ecx, [esp + 028h]
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr CEventPedToChase__dtor
mov al, 1
jmp short loc_66b4d9
loc_66b4c4:
fstp st(0)
fstp st(0)
fstp st(0)
loc_66b4ca:
mov eax, dword ptr [esp + 014h]
cmp eax, 010h
jl near ptr loc_66b341
xor al, al
loc_66b4d9:
mov ecx, dword ptr [esp + 038h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 034h
ret 4
db 090h,090h
.text ends
end
