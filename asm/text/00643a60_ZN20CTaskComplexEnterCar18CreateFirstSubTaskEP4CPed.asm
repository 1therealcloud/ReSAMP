.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCarEnterExit__GetNearestCarDoor:near
extern CEventLeaderEnteredCarAsDriver__ctor:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN16CEventGroupEventC2EP4CPedP6CEvent:near
extern _ZN16CEventGroupEventD2Ev:near
extern _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed:near
extern _ZN21CPedGroupIntelligence8AddEventER6CEvent:near
extern _ZN6CEventnwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK19CPedGroupMembership8IsLeaderEPK4CPed:near
extern _eh_handler_643a60:near
extern dummy_64EEC0:near
extern dummy_64EEE0:near
public _ZN20CTaskComplexEnterCar18CreateFirstSubTaskEP4CPed
public loc_643adc
public loc_643af7
public loc_643b45
public loc_643b47
public loc_643b7b
public loc_643ba2
public loc_643bac
public loc_643bc4
public loc_643c05
public loc_643c38
public loc_643c3c
public loc_643c44
public loc_643c49
.text segment byte public use32 'CODE'
_ZN20CTaskComplexEnterCar18CreateFirstSubTaskEP4CPed:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_643a60
push eax
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr fs:[0], esp
sub esp, 014h
push ebx
push ebp
push esi
mov esi, ecx
mov dword ptr [esi + 04Ch], eax
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
mov edi, dword ptr [esp + 034h]
je near ptr loc_643c3c
mov ecx, dword ptr [eax + 0490h]
test ecx, ecx
jne near ptr loc_643c3c
push eax
call near ptr dummy_64EEC0
add esp, 4
test al, al
je near ptr loc_643c3c
push edi
call near ptr dummy_64EEE0
add esp, 4
test al, al
je near ptr loc_643c3c
test byte ptr [esi + 010h], 1
jne short loc_643adc
mov ecx, dword ptr [esi + 0Ch]
mov al, byte ptr [ecx + 0488h]
test al, al
je near ptr loc_643c3c
loc_643adc:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 0590h]
cmp ecx, 6
jne short loc_643af7
test byte ptr [eax + 05B9h], 1
jne near ptr loc_643c3c
loc_643af7:
push edi
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
mov ebx, eax
mov al, byte ptr [esi + 010h]
add esp, 4
test al, 1
je short loc_643b7b
test al, 6
jne short loc_643b7b
test ebx, ebx
je short loc_643b7b
push edi
lea ecx, [ebx + 8]
call near ptr _ZNK19CPedGroupMembership8IsLeaderEPK4CPed
test al, al
je short loc_643b7b
push 018h
call near ptr _ZN6CEventnwEj
add esp, 4
mov dword ptr [esp + 034h], eax
test eax, eax
mov dword ptr [esp + 02Ch], 0
je short loc_643b45
mov edx, dword ptr [esi + 0Ch]
push edx
mov ecx, eax
call near ptr CEventLeaderEnteredCarAsDriver__ctor
jmp short loc_643b47
loc_643b45:
xor eax, eax
loc_643b47:
push eax
or ebp, 0FFFFFFFFh
push edi
lea ecx, [esp + 018h]
mov dword ptr [esp + 034h], ebp
call near ptr _ZN16CEventGroupEventC2EP4CPedP6CEvent
lea eax, [esp + 010h]
push eax
lea ecx, [ebx + 030h]
mov dword ptr [esp + 030h], 1
call near ptr _ZN21CPedGroupIntelligence8AddEventER6CEvent
lea ecx, [esp + 010h]
mov dword ptr [esp + 02Ch], ebp
call near ptr _ZN16CEventGroupEventD2Ev
loc_643b7b:
mov eax, dword ptr [edi + 046Ch]
mov ebp, 0100h
db 085h,0C5h ; test ebp, eax
push edi
je short loc_643bac
mov ecx, dword ptr [edi + 058Ch]
cmp ecx, dword ptr [esi + 0Ch]
mov ecx, esi
jne short loc_643ba2
push 02CFh
jmp near ptr loc_643c44
loc_643ba2:
push 02C0h
jmp near ptr loc_643c44
loc_643bac:
mov edx, dword ptr [esi + 0Ch]
cmp dword ptr [edx + 0590h], 5
mov ecx, esi
jne short loc_643bc4
push 02CBh
jmp near ptr loc_643c44
loc_643bc4:
push 0320h
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
mov ebx, eax
test ebx, ebx
je short loc_643c38
test dword ptr [edi + 040h], ebp
je short loc_643c38
test byte ptr [edi + 046Ch], 1
jne short loc_643c38
mov eax, dword ptr [esi + 0Ch]
mov cx, word ptr [eax + 022h]
cmp cx, 01CCh
je short loc_643c05
cmp cx, 021Bh
je short loc_643c05
cmp cx, 01BFh
je short loc_643c05
cmp cx, 01A1h
jne short loc_643c38
loc_643c05:
lea ebp, [esi + 014h]
push ebp
add esi, 02Ch
push esi
push eax
push edi
call near ptr CCarEnterExit__GetNearestCarDoor
add esp, 010h
test al, al
je short loc_643c38
mov eax, dword ptr [ebp]
mov dword ptr [ebx + 034h], eax
mov edx, dword ptr [esi]
lea ecx, [ebx + 038h]
mov dword ptr [ecx], edx
mov eax, dword ptr [esi + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 8], edx
mov byte ptr [ebx + 048h], 1
loc_643c38:
mov eax, ebx
jmp short loc_643c49
loc_643c3c:
push edi
mov ecx, esi
push 0516h
loc_643c44:
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
loc_643c49:
mov ecx, dword ptr [esp + 024h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
db 090h,090h
.text ends
end
