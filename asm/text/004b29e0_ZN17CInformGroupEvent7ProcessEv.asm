.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPedGroups10GetGroupIdEP9CPedGroup:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _eh_handler_4b29e0:near
extern unk_c098e0:byte
public _ZN17CInformGroupEvent7ProcessEv
public loc_4b2a17
public loc_4b2a88
public loc_4b2a9b
public loc_4b2aa8
public loc_4b2aaf
public loc_4b2ab6
.text segment byte public use32 'CODE'
_ZN17CInformGroupEvent7ProcessEv:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_4b29e0
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
jne short loc_4b2a17
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je near ptr loc_4b2aaf
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
jmp near ptr loc_4b2aa8
loc_4b2a17:
mov ecx, dword ptr [esi + 0Ch]
cmp ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jae near ptr loc_4b2ab6
push edi
push eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov edi, eax
add esp, 4
test edi, edi
je short loc_4b2a88
push edi
call near ptr _ZN10CPedGroups10GetGroupIdEP9CPedGroup
add esp, 4
test eax, eax
jl short loc_4b2a88
mov cl, byte ptr [eax + unk_c098e0]
test cl, cl
je short loc_4b2a88
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
push eax
mov eax, dword ptr [esi]
push eax
lea ecx, [esp + 010h]
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea ecx, [esp + 8]
push ecx
lea ecx, [edi + 030h]
mov dword ptr [esp + 028h], 0
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 8]
mov dword ptr [esp + 024h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
loc_4b2a88:
mov ecx, dword ptr [esi]
test ecx, ecx
pop edi
je short loc_4b2a9b
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4b2a9b:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4b2aaf
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_4b2aa8:
mov dword ptr [esi + 8], 0
loc_4b2aaf:
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
loc_4b2ab6:
mov ecx, dword ptr [esp + 018h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
