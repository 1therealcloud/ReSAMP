.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTask_858EB0__constructor:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CPopulation20ms_nTotalMissionPedsE:byte
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN20CTaskComplexSequence7AddTaskEP5CTask:near
extern _ZN20CTaskComplexSequenceC2Ev:near
extern _ZN4CPed16SetCharCreatedByEh:near
extern _ZN5CTasknwEj:near
extern _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle:near
extern _ZNK11CEventGroup14GetEventOfTypeEi:near
extern _eh_handler_486300:near
extern sub_5f69e0:near
extern sub_5fb210:near
extern sub_673d00:near
public _ZN11CTheScripts14CleanUpThisPedEP4CPed
public loc_48639f
public loc_4863e7
public loc_486403
public loc_486448
public loc_486457
public loc_48647f
public loc_4864b4
public loc_486505
public loc_486522
public loc_486541
public loc_486573
public loc_486575
public loc_4865c5
public loc_4865ee
public loc_486607
public loc_48663f
public loc_48664c
public loc_48664e
public loc_486654
.text segment byte public use32 'CODE'
_ZN11CTheScripts14CleanUpThisPedEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_486300
push eax
mov dword ptr fs:[0], esp
sub esp, 030h
push ebx
push esi
mov esi, dword ptr [esp + 048h]
test esi, esi
mov bl, 1
je near ptr loc_486654
mov al, byte ptr [esi + 0484h]
cmp al, 2
jne near ptr loc_486654
push 1
mov ecx, esi
call near ptr _ZN4CPed16SetCharCreatedByEh
test byte ptr [esi + 0478h], 010h
jne near ptr loc_48664e
mov eax, dword ptr [esi + 046Ch]
push ebp
mov ebp, 0100h
db 085h,0C5h ; test ebp, eax
push edi
je near ptr loc_48647f
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je near ptr loc_48647f
cmp esi, dword ptr [eax + 0460h]
jne near ptr loc_48647f
mov ecx, dword ptr [eax + 0594h]
xor bl, bl
cmp ecx, 3
jne short loc_4863e7
mov cl, byte ptr [eax + 03BAh]
cmp cl, 039h
je short loc_48639f
cmp cl, 03Ah
je short loc_48639f
mov byte ptr [eax + 03BAh], 014h
loc_48639f:
mov dword ptr [esp + 010h], 0461C4000h
mov edx, dword ptr [esp + 010h]
lea ecx, [eax + 03ECh]
mov dword ptr [ecx], edx
mov dword ptr [esp + 014h], 0C61C4000h
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 018h], 0447A0000h
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov ecx, 0447A0000h
mov dword ptr [eax + 09B0h], ecx
mov dword ptr [eax + 09A8h], ecx
jmp near ptr loc_48647f
loc_4863e7:
cmp ecx, 4
jne short loc_486448
mov cl, byte ptr [eax + 03BAh]
cmp cl, 039h
je short loc_486403
cmp cl, 03Ah
je short loc_486403
mov byte ptr [eax + 03BAh], 016h
loc_486403:
mov dword ptr [esp + 010h], 0461C4000h
mov edx, dword ptr [esp + 010h]
lea ecx, [eax + 03ECh]
mov dword ptr [ecx], edx
mov dword ptr [esp + 014h], 0461C4000h
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 018h], 0447A0000h
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov ecx, 0447A0000h
mov dword ptr [eax + 09B0h], ecx
mov dword ptr [eax + 09A8h], ecx
jmp short loc_48647f
loc_486448:
mov ecx, dword ptr [eax + 0590h]
test ecx, ecx
je short loc_486457
cmp ecx, 9
jne short loc_48647f
loc_486457:
push eax
call near ptr _ZN8CCarCtrl21JoinCarWithRoadSystemEP8CVehicle
mov eax, dword ptr [esi + 058Ch]
mov cl, byte ptr [eax + 03BAh]
add eax, 0390h
add esp, 4
cmp cl, 039h
je short loc_48647f
cmp cl, 03Ah
je short loc_48647f
mov byte ptr [eax + 02Ah], 1
loc_48647f:
mov eax, dword ptr [esi + 046Ch]
and eax, 0FFDFFFFFh
push esi
mov dword ptr [esi + 046Ch], eax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_4864b4
lea edi, [eax + 8]
push esi
mov ecx, edi
call near ptr sub_5f69e0
test al, al
je short loc_4864b4
push esi
mov ecx, edi
call near ptr sub_5fb210
loc_4864b4:
test bl, bl
je near ptr loc_48664c
test dword ptr [esi + 046Ch], ebp
je near ptr loc_4865c5
mov eax, dword ptr [esi + 058Ch]
xor edi, edi
cmp eax, edi
je near ptr loc_4865c5
mov eax, dword ptr [esi + 047Ch]
push 020h
lea ecx, [eax + 068h]
call near ptr _ZNK11CEventGroup14GetEventOfTypeEi
cmp eax, edi
je short loc_486505
mov eax, dword ptr [eax + 010h]
cmp eax, edi
je short loc_486505
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0F4h
je near ptr loc_48664c
loc_486505:
mov eax, dword ptr [esi + 047Ch]
mov ecx, dword ptr [eax + 010h]
cmp ecx, edi
je short loc_486522
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0F4h
je near ptr loc_48664c
loc_486522:
push 040h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 050h], eax
cmp eax, edi
mov dword ptr [esp + 048h], edi
je short loc_486541
mov ecx, eax
call near ptr _ZN20CTaskComplexSequenceC2Ev
mov edi, eax
loc_486541:
or ebx, 0FFFFFFFFh
push 014h
mov dword ptr [esp + 04Ch], ebx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 050h], eax
test eax, eax
mov dword ptr [esp + 048h], 1
je short loc_486573
push 0
push 1
push 0
mov ecx, eax
call near ptr CTask_858EB0__constructor
mov ebp, eax
jmp short loc_486575
loc_486573:
xor ebp, ebp
loc_486575:
push esi
mov dword ptr [esp + 04Ch], ebx
call near ptr sub_673d00
add esp, 4
push ebp
mov ecx, edi
mov ebx, eax
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push ebx
mov ecx, edi
call near ptr _ZN20CTaskComplexSequence7AddTaskEP5CTask
push 0
push edi
push 3
lea ecx, [esp + 01Ch]
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 014h]
push ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 050h], 2
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
jmp short loc_48663f
loc_4865c5:
mov eax, dword ptr [esi + 047Ch]
push 020h
lea ecx, [eax + 068h]
call near ptr _ZNK11CEventGroup14GetEventOfTypeEi
test eax, eax
je short loc_4865ee
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_4865ee
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
cmp eax, 0390h
je short loc_48664c
loc_4865ee:
mov eax, dword ptr [esi + 047Ch]
mov ecx, dword ptr [eax + 010h]
test ecx, ecx
je short loc_486607
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0390h
je short loc_48664c
loc_486607:
push esi
call near ptr sub_673d00
add esp, 4
push 0
push eax
push 3
lea ecx, [esp + 034h]
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 02Ch]
push ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 050h], 3
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 028h]
loc_48663f:
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN19CEventScriptCommandD2Ev
loc_48664c:
pop edi
pop ebp
loc_48664e:
dec dword ptr ds:[_ZN11CPopulation20ms_nTotalMissionPedsE]
loc_486654:
mov ecx, dword ptr [esp + 038h]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
