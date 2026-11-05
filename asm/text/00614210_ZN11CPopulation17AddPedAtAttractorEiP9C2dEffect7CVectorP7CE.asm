.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventAttractor__ctor:near
extern CEventAttractor__dtor:near
extern _Z22GetPedAttractorManagerv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN16CPedIntelligence7ProcessEv:near
extern _ZN20CPedAttractorManager25HasQueueTailArrivedAtSlotEPK9C2dEffectPK7CEntity:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _eh_handler_614210:near
extern dummy_601BB0:near
extern sub_5ea390:near
extern sub_673d00:near
extern unk_863a3c:byte
extern unk_86d26c:byte
public _ZN11CPopulation17AddPedAtAttractorEiP9C2dEffect7CVectorP7CEntityi
public loc_614250
public loc_614271
public loc_614274
public loc_6142a2
public loc_6142b3
public loc_6142c8
public loc_6142ca
public loc_614320
.text segment byte public use32 'CODE'
_ZN11CPopulation17AddPedAtAttractorEiP9C2dEffect7CVectorP7CEntityi:
mov eax, dword ptr fs:[0]
fld dword ptr ds:[unk_863a3c]
push -1
push offset _eh_handler_614210
push eax
mov dword ptr fs:[0], esp
sub esp, 024h
push ebx
mov ebx, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov ecx, dword ptr [ebx + 8]
test ecx, ecx
push ebp
push esi
push edi
je near ptr loc_6142c8
mov edi, dword ptr [ebx + 4]
mov edx, ecx
imul edx, edx, 07C4h
mov edi, edi
loc_614250:
mov al, byte ptr [edi + ecx*1 - 1]
dec ecx
sub edx, 07C4h
test al, al
js short loc_6142a2
mov eax, dword ptr [ebx]
add eax, edx
je short loc_6142a2
mov esi, dword ptr [eax + 014h]
test esi, esi
je short loc_614271
lea eax, [esi + 030h]
jmp short loc_614274
loc_614271:
add eax, 4
loc_614274:
fld dword ptr [esp + 04Ch]
fsub dword ptr [eax]
fld dword ptr [esp + 050h]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fst dword ptr [esp + 010h]
fstp st(2)
fstp st(0)
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6142a2
fstp st(0)
fld dword ptr [esp + 010h]
loc_6142a2:
test ecx, ecx
jne short loc_614250
fcomp dword ptr ds:[unk_86d26c]
fnstsw ax
test ah, 041h
je short loc_6142ca
loc_6142b3:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
mov ecx, dword ptr [esp + 024h]
mov dword ptr fs:[0], ecx
add esp, 030h
ret
loc_6142c8:
fstp st(0)
loc_6142ca:
mov ebx, dword ptr [esp + 058h]
mov ebp, dword ptr [esp + 048h]
push ebx
push ebp
call near ptr _Z22GetPedAttractorManagerv
mov ecx, eax
call near ptr _ZN20CPedAttractorManager25HasQueueTailArrivedAtSlotEPK9C2dEffectPK7CEntity
test al, al
je short loc_6142b3
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [ecx + 028h]
push 0
lea edx, [esp + 050h]
push edx
push eax
push ecx
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
mov esi, eax
add esp, 010h
test esi, esi
je short loc_6142b3
push 1
mov ecx, esi
call near ptr _ZN4CPed16SetCharCreatedByEh
mov eax, dword ptr [esp + 05Ch]
cmp eax, -1
jne short loc_614320
mov eax, 2
loc_614320:
mov ecx, dword ptr [esi + 047Ch]
push eax
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
mov edi, dword ptr [esi + 047Ch]
push esi
call near ptr sub_673d00
add esp, 4
push 0
push 4
push eax
lea ecx, [edi + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
push 03CA3D70Ah
push esi
push ebx
push ebp
call near ptr sub_5ea390
mov edx, dword ptr [esi + 0474h]
add esp, 010h
push 1
push ebx
or edx, 0200000h
push ebp
lea ecx, [esp + 020h]
mov dword ptr [esi + 0474h], edx
call near ptr CEventAttractor__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 018h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 044h], 0
mov word ptr [esp + 02Ah], 0E9h
call near ptr _ZN11CEventGroup3AddER6CEventb
mov ecx, dword ptr [esi + 047Ch]
call near ptr dummy_601BB0
mov ecx, dword ptr [esi + 047Ch]
call near ptr _ZN16CPedIntelligence7ProcessEv
lea ecx, [esp + 014h]
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr CEventAttractor__dtor
mov ecx, dword ptr [esp + 034h]
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
mov dword ptr fs:[0], ecx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
