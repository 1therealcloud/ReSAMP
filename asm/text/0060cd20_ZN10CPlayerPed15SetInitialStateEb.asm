.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventPlayerCommand__ctor:near
extern CEventPlayerCommand__dtor:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern _ZN10CPlayerPed15SetRealMoveAnimEv:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN14CPlayerPedData15SetInitialStateEv:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN18CTaskComplexFacialC2Ev:near
extern _ZN21CPedGroupIntelligence27SetDefaultTaskAllocatorTypeEi:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN23CTaskSimplePlayerOnFootC2Ev:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern _ZN5CFire10ExtinguishEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CEventnwEj:near
extern _ZN6CMBlur14ClearDrunkBlurEv:near
extern _ZN6CTimer13ms_fTimeScaleE:byte
extern _ZNK22CEventEditableResponse11WillRespondEv:near
extern __vt__CEventPlayerCommandToGroup:byte
extern __vt__CEventPlayerCommandToGroupGather:byte
extern _eh_handler_60cd20:near
extern sub_4b57a0:near
extern sub_4d6c00:near
extern sub_5def20:near
extern sub_5e1950:near
extern sub_601da0:near
extern unk_c09924:byte
extern unk_c09950:byte
public _ZN10CPlayerPed15SetInitialStateEb
public loc_60cd84
public loc_60cdf3
public loc_60cdf5
public loc_60ce39
public loc_60ce61
public loc_60ce98
public loc_60ce9a
public loc_60cf70
public loc_60cf72
public loc_60cfc0
public loc_60cfd5
public loc_60cfe6
.text segment byte public use32 'CODE'
_ZN10CPlayerPed15SetInitialStateEb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_60cd20
push eax
mov dword ptr fs:[0], esp
sub esp, 034h
push esi
push edi
mov esi, ecx
call near ptr _ZN6CMBlur14ClearDrunkBlurEv
mov dword ptr ds:[_ZN6CTimer13ms_fTimeScaleE], 03F800000h
mov edi, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi + 040h]
or edx, 2
or edi, 1
mov ecx, esi
mov dword ptr [esi + 01Ch], edi
mov dword ptr [esi + 040h], edx
call near ptr sub_5def20
mov ecx, esi
call near ptr sub_5e1950
or dword ptr [esi + 046Ch], 02000h
mov ecx, dword ptr [esi + 0730h]
test ecx, ecx
je short loc_60cd84
call near ptr _ZN5CFire10ExtinguishEv
loc_60cd84:
push 1
mov ecx, esi
call near ptr _ZN4CPed11SetPedStateE9ePedState
push 1
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [esi + 0474h]
mov edx, dword ptr [esi + 046Ch]
mov ecx, dword ptr [esi + 047Ch]
and eax, 0FFFFFFBDh
and edx, 0FBFFFFFFh
or eax, 04000000h
mov dword ptr [esi + 046Ch], edx
mov dword ptr [esi + 0474h], eax
call near ptr sub_601da0
mov ecx, dword ptr [esi + 018h]
push ecx
call near ptr sub_4d6c00
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 8
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 044h], 0
je short loc_60cdf3
mov ecx, eax
call near ptr _ZN23CTaskSimplePlayerOnFootC2Ev
jmp short loc_60cdf5
loc_60cdf3:
xor eax, eax
loc_60cdf5:
mov ecx, dword ptr [esi + 047Ch]
push 0
push 4
or edi, 0FFFFFFFFh
push eax
add ecx, 4
mov dword ptr [esp + 050h], edi
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov edx, dword ptr [esi + 046Ch]
mov eax, dword ptr [esi + 0480h]
and edx, 0FFEFFFFFh
test eax, eax
mov dword ptr [esi + 04D4h], 036h
mov dword ptr [esi + 046Ch], edx
je short loc_60ce39
and dword ptr [eax + 034h], 0FFFFFFFDh
loc_60ce39:
mov ecx, esi
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
mov edx, dword ptr [esi + 059Ch]
mov byte ptr [edx + 025h], 032h
mov eax, dword ptr [esi + 0FCh]
test eax, eax
je short loc_60ce61
mov eax, dword ptr [esi + 01Ch]
test al, 1
jne short loc_60ce61
or eax, 1
mov dword ptr [esi + 01Ch], eax
loc_60ce61:
push 020h
mov dword ptr [esi + 0FCh], 0
mov dword ptr [esi + 0784h], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 8], eax
test eax, eax
mov dword ptr [esp + 044h], 1
je short loc_60ce98
mov ecx, eax
call near ptr _ZN18CTaskComplexFacialC2Ev
jmp short loc_60ce9a
loc_60ce98:
xor eax, eax
loc_60ce9a:
mov ecx, dword ptr [esi + 047Ch]
push 3
push eax
add ecx, 4
mov dword ptr [esp + 04Ch], edi
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
mov al, byte ptr [esp + 04Ch]
test al, al
jne near ptr loc_60cfd5
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 034h]
test ch, 4
jne near ptr loc_60cfd5
mov eax, dword ptr [eax + 038h]
imul eax, eax, 02D4h
mov byte ptr [eax + unk_c09924], 1
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
push 5
add ecx, offset unk_c09950
call near ptr _ZN21CPedGroupIntelligence27SetDefaultTaskAllocatorTypeEi
push 0
push 0
lea ecx, [esp + 028h]
call near ptr CEventPlayerCommand__ctor
mov dword ptr [esp + 020h], offset __vt__CEventPlayerCommandToGroup
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add ecx, offset _ZN10CPedGroups9ms_groupsE
push ecx
lea ecx, [esp + 024h]
mov dword ptr [esp + 048h], 2
call near ptr sub_4b57a0
lea ecx, [esp + 020h]
call near ptr _ZNK22CEventEditableResponse11WillRespondEv
test al, al
je short loc_60cfc0
push 01Ch
call near ptr _ZN6CEventnwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 04Ch], edi
test edi, edi
mov byte ptr [esp + 044h], 3
je short loc_60cf70
push 0
push 2
mov ecx, edi
call near ptr CEventPlayerCommand__ctor
mov dword ptr [edi], offset __vt__CEventPlayerCommandToGroupGather
mov eax, edi
jmp short loc_60cf72
loc_60cf70:
xor eax, eax
loc_60cf72:
movsx ecx, word ptr [esp + 02Eh]
push eax
mov word ptr [eax + 0Eh], cx
push esi
lea ecx, [esp + 014h]
mov byte ptr [esp + 04Ch], 2
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
mov eax, dword ptr [esi + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
lea edx, [esp + 0Ch]
push edx
add ecx, offset unk_c09950
mov byte ptr [esp + 048h], 4
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 0Ch]
mov byte ptr [esp + 044h], 2
call near ptr _ZN16CEventGroupEventD2Ev
or edi, 0FFFFFFFFh
loc_60cfc0:
lea ecx, [esp + 020h]
mov dword ptr [esp + 044h], edi
mov dword ptr [esp + 020h], offset __vt__CEventPlayerCommandToGroup
call near ptr CEventPlayerCommand__dtor
loc_60cfd5:
mov ecx, dword ptr [esi + 0480h]
test ecx, ecx
pop edi
pop esi
je short loc_60cfe6
call near ptr _ZN14CPlayerPedData15SetInitialStateEv
loc_60cfe6:
mov ecx, dword ptr [esp + 034h]
mov dword ptr fs:[0], ecx
add esp, 040h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
