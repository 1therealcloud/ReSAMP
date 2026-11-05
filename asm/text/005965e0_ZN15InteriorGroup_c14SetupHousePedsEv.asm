.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_8701E8__constructor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN11CPopulation20ChooseGangOccupationEi:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN11CTheScripts16ScriptsForBrainsE:byte
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN15InteriorGroup_c9RemovePedEP4CPed:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN17CScriptsForBrains48StartOrRequestNewStreamedScriptBrainWithThisNameEPKcP7CEntitya:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN5CTasknwEj:near
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern _ZN9CPopCycle25PickGangToCreateMembersOfEv:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _eh_handler_5965e0:near
extern _rand:near
extern aHouse:byte
extern sub_407fb0:near
extern sub_40bbb0:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_bb3d9c:byte
public _ZN15InteriorGroup_c14SetupHousePedsEv
public loc_59663b
public loc_5966f5
public loc_59670d
public loc_596711
public loc_596721
public loc_596725
public loc_596736
public loc_59674c
public loc_596750
public loc_596751
public loc_596756
public loc_5967d4
public loc_5967d6
public loc_5967f4
public loc_596808
public loc_596815
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c14SetupHousePedsEv:
push -1
push offset _eh_handler_5965e0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push ebx
push ebp
push esi
push edi
xor ebx, ebx
push ebx
mov esi, ecx
call near ptr sub_40bbb0
push ebx
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov edi, dword ptr [esi + 8]
mov byte ptr [esi + 036h], bl
mov dword ptr [esp + 028h], ebx
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 030h], ebx
mov eax, dword ptr [edi + 014h]
add esp, 8
cmp eax, ebx
jne short loc_59663b
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_59663b:
mov eax, dword ptr [edi + 014h]
lea ecx, [esp + 020h]
push ecx
push eax
lea edx, [esp + 034h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 02Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 028h], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
xor ecx, ecx
cmp eax, 032h
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
setle cl
mov byte ptr [esp + 013h], bl
inc ecx
cmp eax, ebx
mov dword ptr [esp + 014h], ecx
je short loc_59670d
call near ptr _ZN9CPopCycle25PickGangToCreateMembersOfEv
mov edi, eax
cmp edi, ebx
mov dword ptr [esp + 018h], edi
je short loc_596711
lea edx, [edi - 7]
push edx
call near ptr _ZN11CPopulation20ChooseGangOccupationEi
add esp, 4
cmp eax, -1
jle short loc_596711
mov byte ptr [esp + 013h], 1
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 0Fh
jle short loc_5966f5
mov byte ptr [esp + 013h], bl
jmp short loc_596711
loc_5966f5:
call near ptr _rand
xor ecx, ecx
cmp eax, 03FFFh
setge cl
add ecx, 3
mov dword ptr [esp + 014h], ecx
jmp short loc_596711
loc_59670d:
mov edi, dword ptr [esp + 018h]
loc_596711:
mov eax, dword ptr [esp + 014h]
xor ebp, ebp
cmp eax, ebx
jle near ptr loc_596815
jmp short loc_596725
loc_596721:
mov edi, dword ptr [esp + 018h]
loc_596725:
cmp byte ptr [esp + 013h], bl
je short loc_596736
add edi, -7
push edi
call near ptr _ZN11CPopulation20ChooseGangOccupationEi
jmp short loc_596756
loc_596736:
cmp dword ptr [esp + 014h], 1
jne short loc_596750
call near ptr _rand
cmp eax, 03FFFh
jge short loc_59674c
push ebx
jmp short loc_596751
loc_59674c:
push 1
jmp short loc_596751
loc_596750:
push ebp
loc_596751:
call near ptr sub_407fb0
loc_596756:
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [ecx + 028h]
movsx edi, byte ptr [esi + 036h]
add esp, 4
push ebx
lea edx, [esp + 024h]
push edx
push eax
push ecx
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
add esp, 010h
cmp eax, ebx
mov dword ptr [esi + edi*4 + 038h], eax
je short loc_5967f4
inc byte ptr [esi + 036h]
mov eax, dword ptr [esi + edi*4 + 038h]
push 3
push eax
push offset aHouse
mov ecx, offset _ZN11CTheScripts16ScriptsForBrainsE
call near ptr _ZN17CScriptsForBrains48StartOrRequestNewStreamedScriptBrainWithThisNameEPKcP7CEntitya
mov ecx, dword ptr [esi + edi*4 + 038h]
push 2
call near ptr _ZN4CPed16SetCharCreatedByEh
mov ecx, dword ptr [esi + edi*4 + 038h]
mov ecx, dword ptr [ecx + 047Ch]
push 7
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
cmp eax, ebx
mov dword ptr [esp + 040h], ebx
je short loc_5967d4
push esi
mov ecx, eax
call near ptr CTask_8701E8__constructor
jmp short loc_5967d6
loc_5967d4:
xor eax, eax
loc_5967d6:
mov edx, dword ptr [esi + edi*4 + 038h]
mov ecx, dword ptr [edx + 047Ch]
push ebx
push 4
push eax
add ecx, 4
mov dword ptr [esp + 04Ch], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_5967f4:
cmp byte ptr [ebp + unk_bb3d9c], bl
jne short loc_596808
mov eax, dword ptr [esi + edi*4 + 038h]
push eax
mov ecx, esi
call near ptr _ZN15InteriorGroup_c9RemovePedEP4CPed
loc_596808:
mov eax, dword ptr [esp + 014h]
inc ebp
cmp ebp, eax
jl near ptr loc_596721
loc_596815:
mov ecx, dword ptr [esp + 038h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
