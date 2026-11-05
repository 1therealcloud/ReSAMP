.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870218__constructor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN4CPed14IsPointerValidEv:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN5CTasknwEj:near
extern _ZN6CClock16GetIsTimeInRangeEhh:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern _eh_handler_594e90:near
extern _rand:near
extern random:near
extern sub_407fb0:near
extern sub_594920:near
extern unk_858b14:byte
extern unk_859000:byte
public _ZN15InteriorGroup_c16UpdateOfficePedsEv
public loc_594ef8
public loc_594f48
public loc_594f6c
public loc_594f76
public loc_594f88
public loc_594f97
public loc_59502a
public loc_59502c
public loc_595047
public loc_595063
public loc_595067
public loc_595076
public loc_595090
public loc_595096
public loc_5950a0
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c16UpdateOfficePedsEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_594e90
push eax
mov dword ptr fs:[0], esp
sub esp, 020h
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 034h]
test al, al
push edi
je near ptr loc_595067
mov cl, byte ptr [esi + 035h]
test cl, cl
jne near ptr loc_595063
mov edi, dword ptr [esi + 8]
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov eax, dword ptr [edi + 014h]
test eax, eax
jne short loc_594ef8
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [edi + 014h]
push eax
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_594ef8:
mov edi, dword ptr [edi + 014h]
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 024h]
push edi
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 4]
add esp, 0Ch
mov dword ptr [esp + 018h], edx
mov eax, dword ptr [eax + 8]
push 6
mov ecx, esi
mov dword ptr [esp + 020h], eax
call near ptr sub_594920
push 012h
push 9
mov edi, eax
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
je short loc_594f48
mov eax, edi
cdq
sub eax, edx
push edi
sar eax, 1
push eax
jmp short loc_594f76
loc_594f48:
push 016h
push 012h
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
jne short loc_594f6c
push 9
push 6
call near ptr _ZN6CClock16GetIsTimeInRangeEhh
add esp, 8
test al, al
jne short loc_594f6c
xor eax, eax
jmp short loc_594f88
loc_594f6c:
mov eax, edi
cdq
sub eax, edx
sar eax, 1
push eax
push 0
loc_594f76:
call near ptr random
add esp, 8
cmp eax, 010h
jl short loc_594f88
mov eax, 010h
loc_594f88:
test eax, eax
jle near ptr loc_5950a0
mov dword ptr [esp + 0Ch], eax
or ebp, 0FFFFFFFFh
loc_594f97:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
push eax
call near ptr sub_407fb0
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [ecx + 028h]
movsx edi, byte ptr [esi + 036h]
push 0
lea edx, [esp + 01Ch]
push edx
push eax
push ecx
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
add esp, 014h
test eax, eax
mov dword ptr [esi + edi*4 + 038h], eax
je short loc_595047
inc byte ptr [esi + 036h]
mov ecx, dword ptr [esi + edi*4 + 038h]
push 2
call near ptr _ZN4CPed16SetCharCreatedByEh
mov eax, dword ptr [esi + edi*4 + 038h]
mov ecx, dword ptr [eax + 047Ch]
push 7
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 010h], eax
test eax, eax
mov dword ptr [esp + 034h], 0
je short loc_59502a
push esi
mov ecx, eax
call near ptr CTask_870218__constructor
jmp short loc_59502c
loc_59502a:
xor eax, eax
loc_59502c:
mov ecx, dword ptr [esi + edi*4 + 038h]
mov ecx, dword ptr [ecx + 047Ch]
push 0
push 4
push eax
add ecx, 4
mov dword ptr [esp + 040h], ebp
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_595047:
dec dword ptr [esp + 0Ch]
jne near ptr loc_594f97
pop edi
pop esi
pop ebp
mov ecx, dword ptr [esp + 020h]
mov dword ptr fs:[0], ecx
add esp, 02Ch
ret
loc_595063:
test al, al
jne short loc_5950a0
loc_595067:
mov al, byte ptr [esi + 035h]
test al, al
je short loc_5950a0
lea edi, [esi + 038h]
mov ebp, 010h
loc_595076:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_595096
call near ptr _ZN4CPed14IsPointerValidEv
test al, al
je short loc_595090
mov edx, dword ptr [edi]
push edx
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_595090:
mov dword ptr [edi], 0
loc_595096:
add edi, 4
dec ebp
jne short loc_595076
mov byte ptr [esi + 036h], 0
loc_5950a0:
mov ecx, dword ptr [esp + 02Ch]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
add esp, 02Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
