.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_870244__constructor:near
extern CTask_870290__constructor:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN10Interior_c13GetTileCentreEffP5RwV3d:near
extern _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN5CTasknwEj:near
extern __ftol2:near
extern _eh_handler_594c10:near
extern _rand:near
extern fOne:byte
extern sub_407fb0:near
extern sub_40bbb0:near
extern sub_591b20:near
extern sub_5948c0:near
extern unk_858b14:byte
extern unk_859024:byte
extern unk_866d24:byte
public _ZN15InteriorGroup_c13SetupShopPedsEv
public loc_594c90
public loc_594c9c
public loc_594cc7
public loc_594db3
public loc_594dc1
public loc_594de5
public loc_594de7
public loc_594df1
public loc_594e06
public loc_594e1e
.text segment byte public use32 'CODE'
_ZN15InteriorGroup_c13SetupShopPedsEv:
push -1
push offset _eh_handler_594c10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 020h
push esi
push 1
mov esi, ecx
call near ptr sub_40bbb0
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 8
mov byte ptr [esi + 036h], 0
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859024]
call near ptr __ftol2
movsx edx, byte ptr [esi + 0Fh]
mov ecx, eax
mov eax, 2
sub eax, ecx
imul eax, edx
inc eax
test eax, eax
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 4], 0
jle near ptr loc_594e1e
push ebx
push ebp
push edi
jmp short loc_594c90
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_594c90:
mov eax, dword ptr [esp + 010h]
test eax, eax
jne short loc_594c9c
push 0
jmp short loc_594cc7
loc_594c9c:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_866d24]
call near ptr __ftol2
mov ecx, 1
sub ecx, eax
push ecx
loc_594cc7:
call near ptr sub_407fb0
mov ebp, eax
mov eax, dword ptr [ebp*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ebx, dword ptr [eax + 028h]
add esp, 4
mov ecx, esi
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
call near ptr sub_5948c0
mov edi, eax
lea edx, [esp + 018h]
push edx
lea eax, [esp + 020h]
push eax
push 3
mov ecx, edi
call near ptr sub_591b20
fild dword ptr [esp + 018h]
lea ecx, [esp + 024h]
push ecx
sub esp, 8
fstp dword ptr [esp + 4]
mov ecx, edi
fild dword ptr [esp + 028h]
fstp dword ptr [esp]
call near ptr _ZN10Interior_c13GetTileCentreEffP5RwV3d
fld dword ptr [esp + 02Ch]
movsx edi, byte ptr [esi + 036h]
fadd dword ptr ds:[fOne]
push 0
lea edx, [esp + 028h]
push edx
push ebp
fstp dword ptr [esp + 038h]
push ebx
call near ptr _ZN11CPopulation6AddPedE8ePedTypejRK7CVectorb
add esp, 010h
test eax, eax
mov dword ptr [esi + edi*4 + 038h], eax
je near ptr loc_594e06
inc byte ptr [esi + 036h]
mov ecx, dword ptr [esi + edi*4 + 038h]
push 2
call near ptr _ZN4CPed16SetCharCreatedByEh
mov eax, dword ptr [esi + edi*4 + 038h]
mov ecx, dword ptr [eax + 047Ch]
push 7
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
mov eax, dword ptr [esp + 010h]
test eax, eax
jne short loc_594dc1
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 038h], 0
je short loc_594db3
push 0
push esi
mov ecx, eax
call near ptr CTask_870290__constructor
mov ecx, dword ptr [esi + edi*4 + 038h]
mov ecx, dword ptr [ecx + 047Ch]
jmp short loc_594df1
loc_594db3:
mov ecx, dword ptr [esi + edi*4 + 038h]
mov ecx, dword ptr [ecx + 047Ch]
xor eax, eax
jmp short loc_594df1
loc_594dc1:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 014h], eax
test eax, eax
mov dword ptr [esp + 038h], 1
je short loc_594de5
push esi
mov ecx, eax
call near ptr CTask_870244__constructor
jmp short loc_594de7
loc_594de5:
xor eax, eax
loc_594de7:
mov edx, dword ptr [esi + edi*4 + 038h]
mov ecx, dword ptr [edx + 047Ch]
loc_594df1:
push 0
push 4
add ecx, 4
push eax
mov dword ptr [esp + 044h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
loc_594e06:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 020h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_594c90
pop edi
pop ebp
pop ebx
loc_594e1e:
mov ecx, dword ptr [esp + 024h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 02Ch
ret
db 090h,090h
.text ends
end
