.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv:near
extern _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_:near
extern _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_:near
public _ZN15CTaskSimpleLand13MakeAbortableEP4CPediPK6CEvent
public loc_678f84
public loc_678f98
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleLand13MakeAbortableEP4CPediPK6CEvent:
cmp dword ptr [esp + 8], 2
push esi
mov esi, ecx
jne short loc_678f98
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_678f84
mov dword ptr [eax + 01Ch], 0C47A0000h
mov eax, dword ptr [esi + 8]
or byte ptr [eax + 02Eh], 4
mov ecx, dword ptr [esi + 8]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetFinishCallbackEPFvPS_PvES1_
mov ecx, dword ptr [esi + 8]
push 0
push offset _ZN20CDefaultAnimCallback13DefaultAnimCBEP21CAnimBlendAssociationPv
call near ptr _ZN21CAnimBlendAssociation17SetDeleteCallbackEPFvPS_PvES1_
mov dword ptr [esi + 8], 0
loc_678f84:
mov eax, dword ptr [esp + 8]
and dword ptr [eax + 046Ch], 0FFFFFBFFh
mov al, 1
pop esi
ret 0Ch
loc_678f98:
xor al, al
pop esi
ret 0Ch
db 090h,090h
.text ends
end
