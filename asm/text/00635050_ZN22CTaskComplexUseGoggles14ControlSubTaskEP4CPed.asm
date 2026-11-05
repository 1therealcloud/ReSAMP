.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CTaskSimplePlayerOnFoot18PlayerControlZeldaEP10CPlayerPedb:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern fZero:byte
public _ZN22CTaskComplexUseGoggles14ControlSubTaskEP4CPed
public loc_635094
public loc_6350af
public loc_6350bc
.text segment byte public use32 'CODE'
_ZN22CTaskComplexUseGoggles14ControlSubTaskEP4CPed:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0480h]
push edi
mov edi, dword ptr [ecx + 8]
mov byte ptr [eax + 085h], 1
mov eax, dword ptr [esi + 0480h]
test eax, eax
je short loc_6350bc
mov byte ptr [eax + 084h], 1
mov ecx, dword ptr [esi + 0480h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_635094
mov dword ptr [ecx + 018h], 0
loc_635094:
mov ecx, dword ptr [esi + 047Ch]
push 0
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
je short loc_6350af
push 1
push esi
mov ecx, eax
call near ptr _ZN23CTaskSimplePlayerOnFoot18PlayerControlZeldaEP10CPlayerPedb
loc_6350af:
mov ecx, dword ptr [esi + 0480h]
mov byte ptr [ecx + 084h], 0
loc_6350bc:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
