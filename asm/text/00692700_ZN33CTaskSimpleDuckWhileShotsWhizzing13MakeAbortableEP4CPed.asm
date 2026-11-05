.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleDuck13MakeAbortableEP4CPediPK6CEvent:near
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public _ZN33CTaskSimpleDuckWhileShotsWhizzing13MakeAbortableEP4CPediPK6CEvent
public loc_692724
public loc_69276d
public loc_69278b
public loc_692793
.text segment byte public use32 'CODE'
_ZN33CTaskSimpleDuckWhileShotsWhizzing13MakeAbortableEP4CPediPK6CEvent:
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp ebx, 2
push esi
mov esi, ecx
jne short loc_692724
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 0Ch]
push eax
push ebx
push ecx
mov ecx, esi
call near ptr _ZN15CTaskSimpleDuck13MakeAbortableEP4CPediPK6CEvent
pop esi
pop ebx
ret 0Ch
loc_692724:
push edi
mov edi, dword ptr [esp + 018h]
test edi, edi
je short loc_692793
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 4]
cmp eax, 031h
jne short loc_692793
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
je short loc_69278b
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov dword ptr [esi + 010h], 0
je short loc_69276d
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov dword ptr [esi + 014h], 0
loc_69276d:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 046Ch]
pop edi
and ecx, 0FBFFFFFFh
pop esi
mov dword ptr [eax + 046Ch], ecx
mov al, 1
pop ebx
ret 0Ch
loc_69278b:
pop edi
pop esi
xor al, al
pop ebx
ret 0Ch
loc_692793:
mov eax, dword ptr [esp + 010h]
push edi
push ebx
push eax
mov ecx, esi
call near ptr _ZN15CTaskSimpleDuck13MakeAbortableEP4CPediPK6CEvent
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
