.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif:near
extern _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_61aaa0:near
public sub_61bb10
public loc_61bb2a
public loc_61bb37
public loc_61bb79
public loc_61bb9d
.text segment byte public use32 'CODE'
sub_61bb10:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 040h]
test eax, eax
jl short loc_61bb2a
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 044h], ecx
mov dword ptr [esi + 048h], eax
mov byte ptr [esi + 04Ch], 1
loc_61bb2a:
mov eax, dword ptr [esi + 05Ch]
test al, 8
jne short loc_61bb37
or eax, 4
mov dword ptr [esi + 05Ch], eax
loc_61bb37:
mov edx, dword ptr [esi + 038h]
mov eax, dword ptr [esi + 05Ch]
mov ecx, dword ptr [esi + 03Ch]
push edx
mov edx, dword ptr [esp + 0Ch]
push eax
mov eax, dword ptr [edx + 018h]
push ecx
push eax
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClumpP19CAnimBlendHierarchyif
mov ecx, eax
mov al, byte ptr [esi + 0Ch]
add esp, 010h
test al, 020h
mov dword ptr [esi + 8], ecx
je short loc_61bb79
push esi
push offset sub_61aaa0
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 8]
mov dx, word ptr [ecx + 02Ch]
mov word ptr [esi + 060h], dx
pop esi
ret 4
loc_61bb79:
test byte ptr [esi + 05Ch], 8
jne short loc_61bb9d
test al, 010h
jne short loc_61bb9d
push esi
push offset _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 8]
mov dx, word ptr [ecx + 02Ch]
mov word ptr [esi + 060h], dx
pop esi
ret 4
loc_61bb9d:
push esi
push offset _ZN15CTaskSimpleAnim15FinishRunAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 8]
mov dx, word ptr [ecx + 02Ch]
mov word ptr [esi + 060h], dx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
