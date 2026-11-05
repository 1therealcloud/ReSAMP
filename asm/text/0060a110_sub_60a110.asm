.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern _eh_handler_60a110:near
extern unk_c09924:byte
extern unk_c09928:byte
extern unk_c09950:byte
public sub_60a110
public loc_60a1bb
.text segment byte public use32 'CODE'
sub_60a110:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_60a110
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push ebx
mov ebx, dword ptr [esp + 028h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
push edi
mov edi, ecx
je near ptr loc_60a1bb
mov eax, dword ptr [edi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
cmp eax, 1
jl short loc_60a1bb
mov eax, dword ptr [edi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
mov dl, byte ptr [ecx + unk_c09924]
test dl, dl
je short loc_60a1bb
mov edx, dword ptr [ebx]
push esi
mov esi, dword ptr [eax + 038h]
imul esi, esi, 02D4h
mov ecx, ebx
add esi, offset unk_c09950
call dword ptr [edx + 010h]
push eax
push edi
lea ecx, [esp + 014h]
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN16CEventGroupEventD2Ev
pop esi
loc_60a1bb:
mov ecx, dword ptr [esp + 01Ch]
pop edi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
db 090h,090h
.text ends
end
