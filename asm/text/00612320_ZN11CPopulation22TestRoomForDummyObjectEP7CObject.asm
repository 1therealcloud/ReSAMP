.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZNK7CEntity14GetBoundCentreEv:near
public _ZN11CPopulation22TestRoomForDummyObjectEP7CObject
.text segment byte public use32 'CODE'
_ZN11CPopulation22TestRoomForDummyObjectEP7CObject:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
mov ecx, dword ptr [esi + 0170h]
lea eax, [esp + 010h]
push eax
call near ptr _ZNK7CEntity14GetBoundCentreEv
mov ecx, dword ptr [eax]
push 0
push 0
push 1
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 4]
push 1
mov dword ptr [esp + 018h], edx
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [eax + 8]
push 0
push 0
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push 2
lea ecx, [esp + 03Ch]
push ecx
mov ecx, dword ptr [eax + 014h]
push 0
push ecx
fld dword ptr [ecx + 024h]
lea edx, [esp + 02Ch]
fstp dword ptr [esp]
push edx
call near ptr _ZN6CWorld25FindObjectsKindaCollidingERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
cmp word ptr [esp + 020h], 0
pop esi
sete al
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
