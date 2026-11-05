.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z16FindPlayerWantedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10CPedGroups12GetPedsGroupEPK4CPed:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN19CEventScriptCommandC2EiP5CTaskb:near
extern _ZN19CEventScriptCommandD2Ev:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN5CTasknwEj:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN7CWanted16RemovePursuitCopEP7CCopPed:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern _ZNK4CPed7IsAliveEv:near
extern _eh_handler_563d00:near
public _ZN6CWorld33CallOffChaseForAreaSectorListPedsER8CPtrListffffffff
public loc_563d2b
public loc_563d30
public loc_563d66
public loc_563d68
public loc_563d99
public loc_563db4
public loc_563dcf
public loc_563deb
public loc_563e19
public loc_563e1b
public loc_563e37
public loc_563e39
public loc_563e63
public loc_563e8d
public loc_563ebb
public loc_563ebd
public loc_563efc
public loc_563f0b
.text segment byte public use32 'CODE'
_ZN6CWorld33CallOffChaseForAreaSectorListPedsER8CPtrListffffffff:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_563d00
push eax
mov eax, dword ptr [esp + 010h]
mov dword ptr fs:[0], esp
mov eax, dword ptr [eax]
sub esp, 01Ch
test eax, eax
je near ptr loc_563f0b
push ebx
push esi
push edi
jmp short loc_563d30
loc_563d2b:
mov eax, dword ptr [esp + 038h]
nop
loc_563d30:
mov esi, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov dword ptr [esp + 038h], ecx
je near ptr loc_563efc
push esi
mov word ptr [esi + 02Ch], ax
call near ptr _ZN10CPedGroups12GetPedsGroupEPK4CPed
add esp, 4
test eax, eax
je short loc_563d66
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov edi, eax
jmp short loc_563d68
loc_563d66:
xor edi, edi
loc_563d68:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
je near ptr loc_563efc
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
je near ptr loc_563efc
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_563d99
lea eax, [esi + 4]
loc_563d99:
fld dword ptr [eax]
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_563efc
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_563db4
lea eax, [esi + 4]
loc_563db4:
fld dword ptr [eax]
fcomp dword ptr [esp + 044h]
fnstsw ax
test ah, 5
jp near ptr loc_563efc
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_563dcf
lea eax, [esi + 4]
loc_563dcf:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 040h]
fnstsw ax
test ah, 041h
jne near ptr loc_563efc
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_563deb
lea eax, [esi + 4]
loc_563deb:
fld dword ptr [eax + 4]
fcomp dword ptr [esp + 048h]
fnstsw ax
test ah, 5
jp near ptr loc_563efc
mov eax, dword ptr [esi + 047Ch]
push 03E8h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_563e19
mov ebx, dword ptr [eax + 010h]
jmp short loc_563e1b
loc_563e19:
xor ebx, ebx
loc_563e1b:
mov eax, dword ptr [esi + 047Ch]
push 03EBh
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_563e37
mov edi, dword ptr [eax + 010h]
jmp short loc_563e39
loc_563e37:
xor edi, edi
loc_563e39:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp ebx, eax
je short loc_563e63
test edi, edi
je near ptr loc_563efc
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
jne near ptr loc_563efc
loc_563e63:
mov ecx, esi
call near ptr _ZNK4CPed7IsAliveEv
test al, al
je near ptr loc_563efc
cmp dword ptr [esi + 0598h], 6
jne short loc_563e8d
push esi
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted16RemovePursuitCopEP7CCopPed
loc_563e8d:
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 0Ch], eax
test eax, eax
mov dword ptr [esp + 030h], 0
je short loc_563ebb
push 041000000h
push 0
push 1
push 0
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp short loc_563ebd
loc_563ebb:
xor eax, eax
loc_563ebd:
push 0
push eax
or edi, 0FFFFFFFFh
push 3
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 03Ch], edi
call near ptr _ZN19CEventScriptCommandC2EiP5CTaskb
mov esi, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 014h]
push edx
lea ecx, [esi + 068h]
mov dword ptr [esp + 038h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 010h]
mov dword ptr [esp + 030h], edi
call near ptr _ZN19CEventScriptCommandD2Ev
loc_563efc:
mov eax, dword ptr [esp + 038h]
test eax, eax
jne near ptr loc_563d2b
pop edi
pop esi
pop ebx
loc_563f0b:
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr fs:[0], ecx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
