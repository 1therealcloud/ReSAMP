.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZTV15CTaskSimpleAnim:byte
extern _eh_handler_61a6f0:near
extern fZero:byte
public _ZN15CTaskSimpleAnimD2Ev
public loc_61a769
public loc_61a770
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleAnimD2Ev:
push -1
push offset _eh_handler_61a6f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV15CTaskSimpleAnim
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esp + 010h], 0
je short loc_61a770
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov eax, dword ptr [esi + 8]
mov ecx, 4
or word ptr [eax + 02Eh], cx
test byte ptr [esi + 0Ch], cl
jne short loc_61a769
mov ecx, dword ptr [esi + 8]
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_61a769
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_61a769
mov dword ptr [ecx + 01Ch], 0C0800000h
loc_61a769:
mov dword ptr [esi + 8], 0
loc_61a770:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
