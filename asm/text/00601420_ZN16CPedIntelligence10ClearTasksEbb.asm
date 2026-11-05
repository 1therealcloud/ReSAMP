.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN12CTaskManager11ManageTasksEv:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN13CEventHandler12HandleEventsEv:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN22CPedScriptedTaskRecord7ProcessEv:near
extern _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei:near
extern _ZN5CTasknwEj:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _eh_handler_601420:near
extern sub_4ab840:near
public _ZN16CPedIntelligence10ClearTasksEbb
public loc_6014bc
public loc_6014be
public loc_6014dd
public loc_60150d
public loc_60150f
public loc_60152c
public loc_601540
public loc_601581
public loc_601583
public loc_6015b2
public loc_6015bb
public loc_6015d0
public loc_6015e0
public loc_601614
public loc_601622
public loc_601629
.text segment byte public use32 'CODE'
_ZN16CPedIntelligence10ClearTasksEbb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_601420
push eax
mov al, byte ptr [esp + 010h]
mov dword ptr fs:[0], esp
sub esp, 030h
test al, al
push ebx
push esi
push edi
mov ebx, ecx
je near ptr loc_6015d0
mov eax, dword ptr [ebx]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je near ptr loc_601540
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je near ptr loc_601540
lea edi, [ebx + 068h]
push 02C5h
mov ecx, edi
call near ptr sub_4ab840
test al, al
jne near ptr loc_6015bb
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02C5h
jne short loc_6014dd
push 070h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov dword ptr [esp + 044h], 0
je short loc_6014bc
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx + 058Ch]
push 0
push edx
mov ecx, eax
call near ptr _ZN24CTaskSimpleCarDriveTimedC2EP8CVehiclei
jmp short loc_6014be
loc_6014bc:
xor eax, eax
loc_6014be:
push 0
push eax
or esi, 0FFFFFFFFh
push 3
lea ecx, [esp + 018h]
mov dword ptr [esp + 050h], esi
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov dword ptr [esp + 044h], 1
jmp short loc_60152c
loc_6014dd:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov dword ptr [esp + 044h], 2
je short loc_60150d
mov ecx, dword ptr [ebx]
mov edx, dword ptr [ecx + 058Ch]
push 0
push 0
push edx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
jmp short loc_60150f
loc_60150d:
xor eax, eax
loc_60150f:
push 0
push eax
or esi, 0FFFFFFFFh
push 3
lea ecx, [esp + 018h]
mov dword ptr [esp + 050h], esi
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov dword ptr [esp + 044h], 3
loc_60152c:
push 0
lea eax, [esp + 010h]
push eax
mov ecx, edi
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 0Ch]
jmp short loc_6015b2
loc_601540:
lea edi, [ebx + 068h]
push 0CBh
mov ecx, edi
call near ptr sub_4ab840
test al, al
jne short loc_6015bb
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 04Ch], eax
test eax, eax
mov dword ptr [esp + 044h], 4
je short loc_601581
push 041000000h
push 0
push 0
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_601583
loc_601581:
xor eax, eax
loc_601583:
push 0
push eax
or esi, 0FFFFFFFFh
push 3
lea ecx, [esp + 030h]
mov dword ptr [esp + 050h], esi
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
push 0
lea ecx, [esp + 028h]
push ecx
mov ecx, edi
mov dword ptr [esp + 04Ch], 5
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 024h]
loc_6015b2:
mov dword ptr [esp + 044h], esi
call near ptr _ZN19CEventScriptCommandD2Ev
loc_6015bb:
lea ecx, [ebx + 034h]
call near ptr _ZN13CEventHandler12HandleEventsEv
lea ecx, [ebx + 4]
call near ptr _ZN12CTaskManager11ManageTasksEv
call near ptr _ZN22CPedScriptedTaskRecord7ProcessEv
loc_6015d0:
mov al, byte ptr [esp + 050h]
test al, al
je short loc_601629
xor edi, edi
push ebp
jmp short loc_6015e0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6015e0:
cmp edi, 3
je short loc_601622
lea ebp, [ebx + 4]
push edi
mov ecx, ebp
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
mov esi, eax
test esi, esi
je short loc_601622
mov eax, dword ptr [ebx]
mov edx, dword ptr [esi]
push 0
push 1
push eax
mov ecx, esi
call dword ptr [edx + 018h]
test al, al
je short loc_601614
push edi
push 0
mov ecx, ebp
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
jmp short loc_601622
loc_601614:
mov eax, dword ptr [ebx]
mov edx, dword ptr [esi]
push 0
push 0
push eax
mov ecx, esi
call dword ptr [edx + 018h]
loc_601622:
inc edi
cmp edi, 6
jl short loc_6015e0
pop ebp
loc_601629:
mov ecx, dword ptr [esp + 03Ch]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 03Ch
ret 8
db 090h,090h,090h
.text ends
end
