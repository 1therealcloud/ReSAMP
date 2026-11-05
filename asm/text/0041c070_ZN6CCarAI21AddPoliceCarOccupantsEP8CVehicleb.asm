.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPed__GetWantedLevel:near
extern _Z13FindPlayerPedi:near
extern _ZN12CTaskManager7SetTaskEP5CTaskib:near
extern _ZN16CPedIntelligence10ClearTasksEbb:near
extern _ZN20CTaskComplexCopInCarC2EP8CVehicleP4CPedS3_b:near
extern _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed:near
extern _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib:near
extern _ZN23CTaskSimpleCarSetPedOutD2Ev:near
extern _ZN27CTaskComplexKillPedFromBoatC2EP4CPed:near
extern _ZN4CPed17AttachPedToEntityEP7CEntity7CVectortf11eWeaponType:near
extern _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej:near
extern _ZN5CTasknwEj:near
extern _ZN8CVehicle11SetUpDriverEibb:near
extern _ZN8CVehicle14SetupPassengerEiibb:near
extern _eh_handler_41c070:near
extern random:near
extern randomf:near
extern unk_858c84:byte
public _ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb
public loc_41c0c8
public loc_41c0ef
public loc_41c0f1
public loc_41c144
public loc_41c162
public loc_41c16e
public loc_41c1ad
public loc_41c20b
public loc_41c20d
public loc_41c23b
public loc_41c258
public loc_41c27a
public loc_41c2c7
public loc_41c392
public loc_41c394
public loc_41c3bc
public def_41C0C1
public jpt_41C0C1
public loc_41c3f0
.text segment byte public use32 'CODE'
_ZN6CCarAI21AddPoliceCarOccupantsEP8CVehicleb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_41c070
push eax
mov dword ptr fs:[0], esp
sub esp, 024h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 040h]
mov al, byte ptr [esi + 042Ah]
test al, 040h
push edi
db 0Fh,085h,02Bh,03h,00h,00h ; jne 0x41c3c9
or al, 040h
mov byte ptr [esi + 042Ah], al
movsx eax, word ptr [esi + 022h]
add eax, 0FFFFFE55h
cmp eax, 0ACh
db 0Fh,087h,0Fh,03h,00h,00h ; ja 0x41c3c9
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x41c3f0]
dd offset loc_41c3f0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x41c3dc]
dd offset jpt_41C0C1
loc_41c0c8:
push 0
push 0
push -1
mov ecx, esi
call near ptr _ZN8CVehicle11SetUpDriverEibb
push -1
mov ebx, eax
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
add esp, 4
test eax, eax
je short loc_41c0ef
mov eax, dword ptr [eax]
jmp short loc_41c0f1
loc_41c0ef:
xor eax, eax
loc_41c0f1:
mov eax, dword ptr [eax + 02Ch]
cmp eax, 1
jle near ptr loc_41c23b
push 0
push 0
push -1
push 0
mov ecx, esi
call near ptr _ZN8CVehicle14SetupPassengerEiibb
push -1
mov ebp, eax
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 2
jle short loc_41c16e
push 03F800000h
push 0
call near ptr randomf
fcomp dword ptr ds:[unk_858c84]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_41c144
mov ecx, ebx
jmp short loc_41c162
loc_41c144:
push 03F800000h
push 0
call near ptr randomf
fcomp dword ptr ds:[unk_858c84]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_41c16e
mov ecx, ebp
loc_41c162:
push 03E8h
push 019h
call near ptr _ZN4CPed17GiveDelayedWeaponE11eWeaponTypej
loc_41c16e:
mov ecx, dword ptr [ebx + 047Ch]
push 1
push 1
call near ptr _ZN16CPedIntelligence10ClearTasksEbb
push 034h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 044h], edi
xor eax, eax
cmp edi, eax
mov dword ptr [esp + 03Ch], eax
je short loc_41c1ad
push 1
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
push ebp
push esi
mov ecx, edi
call near ptr _ZN20CTaskComplexCopInCarC2EP8CVehicleP4CPedS3_b
loc_41c1ad:
mov ecx, dword ptr [ebx + 047Ch]
push 1
push 3
push eax
add ecx, 4
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov ecx, dword ptr [ebp + 047Ch]
push 1
push 1
call near ptr _ZN16CPedIntelligence10ClearTasksEbb
push 034h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 044h], edi
test edi, edi
mov dword ptr [esp + 03Ch], 1
je short loc_41c20b
push 0
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
push ebx
push esi
mov ecx, edi
call near ptr _ZN20CTaskComplexCopInCarC2EP8CVehicleP4CPedS3_b
jmp short loc_41c20d
loc_41c20b:
xor eax, eax
loc_41c20d:
mov ecx, dword ptr [ebp + 047Ch]
push 1
push 3
push eax
add ecx, 4
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
mov ecx, dword ptr [esp + 034h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
loc_41c23b:
mov al, byte ptr [esp + 048h]
test al, al
jne short loc_41c258
push 064h
push 0
call near ptr random
add esp, 8
cmp eax, 032h
jge near ptr def_41C0C1
loc_41c258:
push 0
push 0
push -1
push 0
mov ecx, esi
call near ptr _ZN8CVehicle14SetupPassengerEiibb
mov ecx, dword ptr [esp + 034h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
loc_41c27a:
push 0
push 0
push -1
mov ecx, esi
call near ptr _ZN8CVehicle11SetUpDriverEibb
push 0
push 0
push -1
push 0
mov ecx, esi
call near ptr _ZN8CVehicle14SetupPassengerEiibb
push 0
push 0
push -1
push 1
mov ecx, esi
call near ptr _ZN8CVehicle14SetupPassengerEiibb
push 0
push 0
push -1
push 2
mov ecx, esi
call near ptr _ZN8CVehicle14SetupPassengerEiibb
mov ecx, dword ptr [esp + 034h]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebp
pop ebx
add esp, 030h
ret
loc_41c2c7:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
mov ecx, eax
call near ptr CPed__GetWantedLevel
cmp eax, 1
jle near ptr loc_41c3bc
push 0
push 0
push -1
mov ecx, esi
call near ptr _ZN8CVehicle11SetUpDriverEibb
push 1
push 0Ah
push esi
lea ecx, [esp + 028h]
mov edi, eax
call near ptr _ZN23CTaskSimpleCarSetPedOutC2EP8CVehicleib
mov ebx, 2
push edi
lea ecx, [esp + 020h]
mov dword ptr [esp + 040h], ebx
call near ptr _ZN23CTaskSimpleCarSetPedOut10ProcessPedEP4CPed
push 016h
push 040C90FDBh
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [esp + 028h], 0
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 02Ch], 040400000h
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 030h], 040000000h
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 8], edx
push esi
mov ecx, edi
call near ptr _ZN4CPed17AttachPedToEntityEP7CEntity7CVectortf11eWeaponType
mov ebp, dword ptr [edi + 046Ch]
or ebp, 0200000h
push 010h
mov dword ptr [edi + 046Ch], ebp
call near ptr _ZN5CTasknwEj
mov ebp, eax
add esp, 4
mov dword ptr [esp + 044h], ebp
test ebp, ebp
mov byte ptr [esp + 03Ch], 3
je short loc_41c392
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
mov ecx, ebp
call near ptr _ZN27CTaskComplexKillPedFromBoatC2EP4CPed
jmp short loc_41c394
loc_41c392:
xor eax, eax
loc_41c394:
mov edi, dword ptr [edi + 047Ch]
push 0
push 3
push eax
lea ecx, [edi + 4]
mov byte ptr [esp + 048h], bl
call near ptr _ZN12CTaskManager7SetTaskEP5CTaskib
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 03Ch], 0FFFFFFFFh
call near ptr _ZN23CTaskSimpleCarSetPedOutD2Ev
loc_41c3bc:
push 0
push 0
mov ecx, esi
push -1
call near ptr _ZN8CVehicle11SetUpDriverEibb
def_41C0C1:
mov ecx, dword ptr [esp + 034h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 030h
ret
jpt_41C0C1:
dd offset loc_41c27a
dd offset loc_41c2c7
dd offset loc_41c3bc
dd offset loc_41c0c8
dd offset def_41C0C1
loc_41c3f0:
db 00h,04h,04h,01h,04h,02h,03h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,00h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 02h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,03h,03h,03h,03h,090h,090h,090h
.text ends
end
