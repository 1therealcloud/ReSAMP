.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPed__RestartNonPartialAnims:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN23CTaskSimplePlayerOnFootC2Ev:near
extern _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv:near
extern _ZN5CTasknwEj:near
extern _ZN8CGarages22IsPointWithinAnyGarageER7CVector:near
extern _ZN8CVehicle12RemoveDriverEb:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
extern _ZN8CVehicle20ClearGettingOutFlagsEh:near
extern _ZN8CVehicle22ChangeLawEnforcerStateEh:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
extern _eh_handler_647d10:near
extern nullsub_43:near
extern sub_6479b0:near
extern sub_64f680:near
extern sub_673d00:near
extern unk_86eee0:byte
public _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
public loc_647d6d
public loc_647dc6
public loc_647de6
public loc_647df6
public loc_647e39
public loc_647e60
public loc_647e66
public loc_647e72
public loc_647e75
public loc_647eb4
public loc_647f00
public loc_647f2e
public loc_647f30
public loc_647f4d
public loc_647f82
public loc_647fa0
public loc_647fca
.text segment byte public use32 'CODE'
_ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_647d10
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
push esi
mov esi, dword ptr [esp + 024h]
mov edx, dword ptr [esi + 01Ch]
push edi
mov edi, ecx
mov ecx, dword ptr [esi + 046Ch]
and ecx, 0FFFFFEFFh
mov ebx, 1
or edx, ebx
mov dword ptr [esi + 046Ch], ecx
mov ecx, esi
mov dword ptr [esi + 01Ch], edx
call near ptr nullsub_43
mov al, byte ptr [edi + 013h]
test al, al
jne short loc_647d6d
mov eax, dword ptr [edi + 0Ch]
push eax
push 0
push esi
call near ptr sub_6479b0
add esp, 0Ch
loc_647d6d:
push esi
call near ptr sub_64f680
add esp, 4
mov ecx, esi
call near ptr CPed__RestartNonPartialAnims
mov al, byte ptr [edi + 013h]
test al, al
jne short loc_647dc6
mov al, byte ptr [edi + 012h]
test al, al
jne short loc_647dc6
mov ecx, dword ptr [edi + 8]
cmp dword ptr [ecx + 0594h], 5
je short loc_647dc6
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
lea edx, [esi + 044h]
mov dword ptr [edx], eax
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
loc_647dc6:
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je near ptr loc_647eb4
xor eax, eax
mov al, byte ptr [edi + 014h]
test al, al
je short loc_647de6
mov ecx, dword ptr [edi + 8]
push eax
call near ptr _ZN8CVehicle20ClearGettingOutFlagsEh
loc_647de6:
mov cl, byte ptr [edi + 015h]
test cl, cl
je short loc_647df6
mov eax, dword ptr [edi + 8]
sub byte ptr [eax + 0485h], cl
loc_647df6:
mov ecx, dword ptr [esi + 058Ch]
cmp dword ptr [ecx + 0460h], esi
jne short loc_647e60
mov dl, byte ptr [edi + 010h]
test dl, dl
sete dl
push edx
call near ptr _ZN8CVehicle12RemoveDriverEb
mov eax, dword ptr [esi + 058Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
or cl, 020h
mov byte ptr [eax + 036h], cl
mov eax, dword ptr [esi + 058Ch]
cmp dword ptr [eax + 04F8h], 5
jne short loc_647e39
mov dword ptr [eax + 04F8h], ebx
loc_647e39:
cmp dword ptr [esi + 0598h], 6
jne short loc_647e66
mov ecx, dword ptr [esi + 058Ch]
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
je short loc_647e66
mov ecx, dword ptr [esi + 058Ch]
push 0
call near ptr _ZN8CVehicle22ChangeLawEnforcerStateEh
jmp short loc_647e66
loc_647e60:
push esi
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
loc_647e66:
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_647e72
add eax, 030h
jmp short loc_647e75
loc_647e72:
lea eax, [esi + 4]
loc_647e75:
mov edx, dword ptr [eax]
mov dword ptr [esp + 0Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], ecx
mov edx, dword ptr [eax + 8]
lea eax, [esp + 0Ch]
push eax
mov dword ptr [esp + 018h], edx
call near ptr _ZN8CGarages22IsPointWithinAnyGarageER7CVector
add esp, 4
test al, al
je short loc_647eb4
mov eax, dword ptr [esi + 058Ch]
and byte ptr [eax + 04A8h], 0E7h
mov eax, dword ptr [esi + 058Ch]
and byte ptr [eax + 0428h], 0BFh
loc_647eb4:
mov al, byte ptr [edi + 012h]
test al, al
jne short loc_647f00
mov al, byte ptr [edi + 013h]
test al, al
jne short loc_647f00
mov ecx, dword ptr [esi + 058Ch]
test ecx, ecx
je short loc_647f00
cmp dword ptr [ecx + 0590h], 9
jne short loc_647f00
fld dword ptr [ecx + 044h]
fabs
fcomp qword ptr ds:[unk_86eee0]
fnstsw ax
test ah, 5
jp short loc_647f00
fld dword ptr [ecx + 048h]
fabs
fcomp qword ptr ds:[unk_86eee0]
fnstsw ax
test ah, 5
jp short loc_647f00
or byte ptr [ecx + 0614h], 010h
loc_647f00:
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_647f4d
push 01Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_647f2e
mov ecx, eax
call near ptr _ZN23CTaskSimplePlayerOnFootC2Ev
jmp short loc_647f30
loc_647f2e:
xor eax, eax
loc_647f30:
mov ecx, dword ptr [esi + 047Ch]
push 0
push 4
push eax
add ecx, 4
mov dword ptr [esp + 02Ch], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
jmp short loc_647fa0
loc_647f4d:
cmp byte ptr [esi + 0484h], 2
jne short loc_647f82
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], ebx
je short loc_647f2e
push 041000000h
push 0
push ebx
push 0F423Fh
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_647f30
loc_647f82:
push ebp
mov ebp, dword ptr [esi + 047Ch]
push esi
call near ptr sub_673d00
add esp, 4
push 0
push 4
push eax
lea ecx, [ebp + 4]
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
pop ebp
loc_647fa0:
mov ecx, esi
call near ptr _ZN4CPed31ReplaceWeaponWhenExitingVehicleEv
or dword ptr [esi + 0474h], 8
mov dword ptr [esi + 0530h], ebx
mov edi, dword ptr [edi + 8]
test edi, edi
je short loc_647fca
mov ecx, dword ptr [edi + 040h]
mov eax, 08000000h
db 085h,0C8h ; test eax, ecx
je short loc_647fca
or dword ptr [esi + 040h], eax
loc_647fca:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
mov al, bl
pop ebx
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
.text ends
end
