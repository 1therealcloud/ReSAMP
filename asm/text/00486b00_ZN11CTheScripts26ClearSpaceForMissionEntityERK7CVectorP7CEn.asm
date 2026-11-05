.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN4CPed12CanBeDeletedEv:near
extern _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle12CanBeDeletedEv:near
extern __ftol2:near
extern fZero:byte
extern sub_4185c0:near
extern unk_a951f8:byte
extern unk_a95778:byte
public _ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity
public loc_486b13
public loc_486b73
public loc_486b96
public loc_486b9e
public loc_486bb0
public loc_486bf6
public loc_486c10
public loc_486c2d
public loc_486c71
public loc_486cb9
public loc_486cf6
public loc_486cfc
public loc_486d10
public loc_486d28
public loc_486d37
public loc_486d4e
public loc_486d52
public loc_486d6b
public loc_486d6d
.text segment byte public use32 'CODE'
_ZN11CTheScripts26ClearSpaceForMissionEntityERK7CVectorP7CEntity:
mov al, byte ptr ds:[unk_a95778]
sub esp, 050h
test al, 1
jne short loc_486b13
or dword ptr ds:[unk_a95778], 1
loc_486b13:
push ebp
push edi
mov edi, dword ptr [esp + 060h]
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + 024h]
xor ebp, ebp
push ebp
push ebp
push 1
push 1
push ebp
lea ecx, [esp + 02Ch]
push ecx
mov ecx, dword ptr [esp + 074h]
push 010h
lea edx, [esp + 024h]
push edx
push ebp
push eax
push ecx
mov dword ptr [esp + 03Ch], eax
mov dword ptr [esp + 034h], ebp
call near ptr _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
mov eax, dword ptr [esp + 034h]
add esp, 02Ch
cmp ax, bp
jle near ptr loc_486d6d
push ebx
push esi
movsx esi, ax
cmp esi, ebp
jle short loc_486b9e
xor eax, eax
mov edx, 0100h
loc_486b73:
lea ecx, [esp + eax*4 + 020h]
mov eax, dword ptr [ecx]
cmp eax, edi
je short loc_486b96
mov bl, byte ptr [eax + 036h]
and bl, 7
cmp bl, 3
jne short loc_486b96
test dword ptr [eax + 046Ch], edx
je short loc_486b96
mov dword ptr [ecx], 0
loc_486b96:
inc ebp
movzx eax, bp
cmp eax, esi
jl short loc_486b73
loc_486b9e:
xor eax, eax
cmp esi, eax
mov dword ptr [esp + 018h], eax
jle near ptr loc_486d6b
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_486bb0:
mov esi, dword ptr [esp + eax*4 + 020h]
cmp esi, edi
je near ptr loc_486d52
test esi, esi
je near ptr loc_486d52
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov ebp, eax
mov eax, dword ptr [ebp + 02Ch]
test eax, eax
mov dword ptr [esp + 01Ch], eax
je near ptr loc_486d52
mov cl, byte ptr [eax + 6]
test cl, cl
movsx edx, cl
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fstp dword ptr [esp + 014h]
jle short loc_486bf6
mov byte ptr [eax + 6], 0
loc_486bf6:
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_486c10
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_486c10:
mov eax, dword ptr [edi + 014h]
test eax, eax
mov ebx, dword ptr [esi + 014h]
jne short loc_486c2d
mov ecx, edi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [edi + 014h]
push ecx
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_486c2d:
mov edi, dword ptr [edi + 014h]
push 0
push 0
push 0
push offset unk_a951f8
mov ecx, esi
call near ptr _ZN7CEntity11GetColModelEv
push eax
push ebx
push ebp
push edi
call near ptr sub_4185c0
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fZero]
mov edi, eax
add esp, 020h
fnstsw ax
test ah, 041h
jne short loc_486c71
fld dword ptr [esp + 014h]
call near ptr __ftol2
mov edx, dword ptr [esp + 01Ch]
mov byte ptr [edx + 6], al
loc_486c71:
test edi, edi
jle near ptr loc_486d4e
xor eax, eax
mov al, byte ptr [esi + 036h]
and eax, 7
sub eax, 2
je short loc_486cb9
dec eax
jne near ptr loc_486d4e
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_486d4e
mov ecx, esi
call near ptr _ZN4CPed12CanBeDeletedEv
test al, al
je near ptr loc_486d4e
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
jmp near ptr loc_486d4e
loc_486cb9:
test byte ptr [esi + 0428h], 8
jne near ptr loc_486d4e
mov ecx, esi
call near ptr _ZNK8CVehicle12CanBeDeletedEv
test al, al
je short loc_486d4e
mov eax, dword ptr [esi + 0460h]
test eax, eax
lea edi, [esi + 0460h]
je short loc_486cfc
push eax
call near ptr _ZN11CPopulation9RemovePedEP4CPed
mov ecx, dword ptr [edi]
add esp, 4
test ecx, ecx
je short loc_486cf6
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_486cf6:
mov dword ptr [edi], 0
loc_486cfc:
mov al, byte ptr [esi + 0488h]
xor ebx, ebx
test al, al
jbe short loc_486d37
lea ebp, [esi + 0464h]
mov edi, edi
loc_486d10:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_486d28
push edi
mov ecx, esi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
push edi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_486d28:
movzx eax, byte ptr [esi + 0488h]
inc ebx
add ebp, 4
cmp ebx, eax
jl short loc_486d10
loc_486d37:
push esi
call near ptr _ZN8CCarCtrl32RemoveFromInterestingVehicleListEP8CVehicle
push esi
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov edx, dword ptr [esi]
add esp, 8
push 1
mov ecx, esi
call dword ptr [edx]
loc_486d4e:
mov edi, dword ptr [esp + 068h]
loc_486d52:
mov eax, dword ptr [esp + 018h]
movsx ecx, word ptr [esp + 010h]
inc eax
mov dword ptr [esp + 018h], eax
movzx eax, ax
cmp eax, ecx
jl near ptr loc_486bb0
loc_486d6b:
pop esi
pop ebx
loc_486d6d:
pop edi
pop ebp
add esp, 050h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
