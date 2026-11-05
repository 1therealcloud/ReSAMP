.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZTV15CTaskSimpleDuck:byte
extern _eh_handler_692030:near
extern fZero:byte
public _ZN15CTaskSimpleDuckD2Ev
public loc_6920a2
public loc_6920df
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuckD2Ev:
push -1
push offset _eh_handler_692030
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV15CTaskSimpleDuck
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_6920a2
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 010h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6920a2
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6920a2
mov al, byte ptr [ecx + 02Eh]
shr al, 4
test al, 1
je short loc_6920a2
mov dword ptr [ecx + 01Ch], 0C1000000h
loc_6920a2:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_6920df
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6920df
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_6920df
mov dword ptr [ecx + 01Ch], 0C1000000h
loc_6920df:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h
.text ends
end
