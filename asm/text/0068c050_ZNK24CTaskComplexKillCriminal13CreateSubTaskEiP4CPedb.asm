.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z:near
extern CTask_86EAAC__constructor:near
extern CTask_86EADC__constructor:near
extern _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb:near
extern _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb:near
extern _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab:near
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZN4CPed16SetCurrentWeaponE11eWeaponType:near
extern _ZN4CPed26SetPedDefaultDecisionMakerEv:near
extern _ZN5CTasknwEj:near
extern _eh_handler_68c050:near
extern unk_85862c:byte
public _ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb
public loc_68c09f
public loc_68c0ce
public loc_68c105
public loc_68c13e
public loc_68c177
public loc_68c1b3
public loc_68c242
public loc_68c296
public loc_68c29f
public loc_68c2db
public loc_68c308
public loc_68c33a
public loc_68c368
public loc_68c36a
public def_68C0C7
public jpt_68C0C7
public loc_68c3ac
.text segment byte public use32 'CODE'
_ZNK24CTaskComplexKillCriminal13CreateSubTaskEiP4CPedb:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_68c050
push eax
mov al, byte ptr [esp + 018h]
mov dword ptr fs:[0], esp
push ebx
mov ebx, dword ptr [esp + 014h]
push esi
push edi
xor edi, edi
test al, al
mov esi, ecx
jne short loc_68c09f
mov ecx, dword ptr [esi + 8]
cmp ecx, edi
je short loc_68c09f
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, ebx
jne short loc_68c09f
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 0Ch
loc_68c09f:
cmp ebx, 02D4h
db 0Fh,08Fh,030h,02h,00h,00h ; jg 0x68c2db
db 0Fh,084h,02h,01h,00h,00h ; je 0x68c1b3
lea eax, [ebx - 02BCh]
cmp eax, 9
db 0Fh,087h,0BFh,02h,00h,00h ; ja 0x68c37f
db 0Fh,0B6h,088h ; movzx ecx, byte ptr [eax + 0x68c3ac]
dd offset loc_68c3ac
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x68c398]
dd offset jpt_68C0C7
loc_68c0ce:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
cmp eax, edi
mov dword ptr [esp + 014h], 4
je near ptr loc_68c296
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [edx + 058Ch]
push ecx
mov ecx, eax
call near ptr CTask_86EAAC__constructor
mov edi, eax
jmp near ptr def_68C0C7
loc_68c105:
push 050h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
cmp eax, edi
mov dword ptr [esp + 014h], 5
je near ptr loc_68c296
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [edx + 058Ch]
push edi
push edi
push ecx
mov ecx, eax
call near ptr CTask_86EADC__constructor
mov edi, eax
jmp near ptr def_68C0C7
loc_68c13e:
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
cmp eax, edi
mov dword ptr [esp + 014h], 6
je near ptr loc_68c296
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [edx + 058Ch]
push edi
push edi
push ecx
mov ecx, eax
call near ptr _ZN19CTaskSimpleCarDriveC2EP8CVehicleP28CTaskUtilityLineUpPedWithCarb
mov edi, eax
jmp near ptr def_68C0C7
loc_68c177:
push 034h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
cmp eax, edi
mov dword ptr [esp + 014h], 8
je near ptr loc_68c296
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [edx + 058Ch]
push edi
push 1
push edi
push edi
push ecx
mov ecx, eax
call near ptr _ZN20CTaskComplexLeaveCarC2EP8CVehicleiibb
mov edi, eax
jmp near ptr def_68C0C7
loc_68c1b3:
mov ebx, dword ptr [esp + 020h]
mov ecx, dword ptr [ebx + 058Ch]
cmp ecx, edi
je near ptr def_68C0C7
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
je near ptr loc_68c29f
cmp dword ptr [eax + 058Ch], edi
je near ptr loc_68c29f
cmp dword ptr [ecx + 0590h], 9
push 02Ch
jne short loc_68c242
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, edi
mov dword ptr [esp + 014h], edi
je near ptr loc_68c296
mov edx, dword ptr [esi + 0Ch]
mov edx, dword ptr [edx + 058Ch]
movzx ecx, byte ptr [edx + 03D0h]
mov dword ptr [esp + 024h], ecx
push ecx
fild dword ptr [esp + 028h]
mov ecx, eax
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
push 2
push 035h
push edx
mov edx, dword ptr [ebx + 058Ch]
push edx
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov edi, eax
jmp near ptr def_68C0C7
loc_68c242:
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 020h], eax
cmp eax, edi
mov dword ptr [esp + 014h], 1
je short loc_68c296
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx + 058Ch]
movzx ecx, byte ptr [edx + 03D0h]
mov dword ptr [esp + 024h], ecx
push ecx
fild dword ptr [esp + 028h]
mov ecx, eax
fadd dword ptr ds:[unk_85862c]
fstp dword ptr [esp]
push 2
push 012h
push edx
mov edx, dword ptr [ebx + 058Ch]
push edx
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov edi, eax
jmp near ptr def_68C0C7
loc_68c296:
xor eax, eax
mov edi, eax
jmp near ptr def_68C0C7
loc_68c29f:
push 02Ch
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
cmp eax, edi
mov dword ptr [esp + 014h], 2
je short loc_68c296
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ebx + 058Ch]
push 041A00000h
push 2
push 037h
push ecx
push edx
mov ecx, eax
call near ptr ??0CTaskComplexCarDriveMission@@QAE@PAVCVehicle@@PAV2@IIM@Z
mov edi, eax
jmp near ptr def_68C0C7
loc_68c2db:
sub ebx, 03E8h
je short loc_68c33a
sub ebx, 016h
je short loc_68c308
sub ebx, 0118h
jne near ptr def_68C0C7
mov esi, dword ptr [esi + 0Ch]
cmp esi, edi
je near ptr def_68C0C7
mov ecx, esi
call near ptr _ZN4CPed26SetPedDefaultDecisionMakerEv
jmp short def_68C0C7
loc_68c308:
push 044h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
cmp eax, edi
mov dword ptr [esp + 014h], 7
je short loc_68c368
mov ecx, dword ptr [esi + 0Ch]
push edi
push 8
push 046h
push 0428C0000h
push edi
push ecx
mov ecx, eax
call near ptr _ZN22CTaskSimpleGangDriveByC2EP7CEntityPK7CVectorfaab
jmp short loc_68c36a
loc_68c33a:
push 038h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
cmp eax, edi
mov dword ptr [esp + 014h], 3
je short loc_68c368
mov edx, dword ptr [esi + 0Ch]
push 1
push edi
push edi
push edi
push -1
push edx
mov ecx, eax
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
jmp short loc_68c36a
loc_68c368:
xor eax, eax
loc_68c36a:
mov ecx, dword ptr [esp + 020h]
push 016h
mov dword ptr [esp + 018h], 0FFFFFFFFh
mov edi, eax
call near ptr _ZN4CPed16SetCurrentWeaponE11eWeaponType
def_68C0C7:
mov ecx, dword ptr [esp + 0Ch]
mov eax, edi
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
add esp, 0Ch
ret 0Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
jpt_68C0C7:
dd offset loc_68c105
dd offset loc_68c0ce
dd offset loc_68c177
dd offset loc_68c13e
dd offset def_68C0C7
loc_68c3ac:
db 00h,01h,04h,04h,02h,04h,04h,04h,04h,03h,090h,090h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
