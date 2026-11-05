.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z13FindPlayerPedi:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN6CStats13DecrementStatEtf:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats20PedsKilledOfThisTypeE:byte
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CWorld7PlayersE:byte
extern _ZN7CDarkel10WeaponTypeE:byte
extern _ZN7CDarkel11KillsNeededE:byte
extern _ZN7CDarkel13bNeedHeadShotE:byte
extern _ZN7CDarkel15RegisteredKillsE:byte
extern _ZN7CDarkel22CheckDamagedWeaponTypeEii:near
extern _ZN7CDarkel30ThisPedShouldBeKilledForFrenzyEPK4CPed:near
extern _ZN7CDarkel6StatusE:byte
extern _ZN9CGangWars20AddKillToProvocationEi:near
extern _ZN9CPopCycle19PlayerKilledADealerEv:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern unk_b78ee0:byte
extern unk_c09928:byte
public _ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi
public loc_43dcf5
public loc_43dd09
public loc_43dd29
public loc_43dd90
public loc_43ddac
public loc_43ddc0
public loc_43ddce
public loc_43dde3
public loc_43ddef
public loc_43ddfb
public loc_43de05
public loc_43de1f
public loc_43de3f
public loc_43de54
public loc_43de59
public loc_43de61
public loc_43de96
public loc_43dea3
public loc_43deb9
public loc_43def1
public loc_43df00
public loc_43df04
public loc_43df10
.text segment byte public use32 'CODE'
_ZN7CDarkel20RegisterKillByPlayerEPK4CPed11eWeaponTypebi:
push edi
mov edi, dword ptr [esp + 8]
mov eax, dword ptr [edi + 0598h]
add eax, -6
cmp eax, 0Bh
db 0Fh,087h,0A9h,00h,00h,00h ; ja 0x43dd90
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x43df10]
dd offset loc_43df10
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x43df04]
dd offset loc_43df04
loc_43dcf5:
push 03FC00000h
push 044h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
jmp near ptr loc_43dd90
loc_43dd09:
push 03F400000h
push 044h
call near ptr _ZN6CStats13IncrementStatEtf
push 03F800000h
push 0EFh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 010h
jmp short loc_43dd90
loc_43dd29:
push 040A00000h
push 044h
call near ptr _ZN6CStats13DecrementStatEtf
push 03F800000h
push 0F0h
call near ptr _ZN6CStats13IncrementStatEtf
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add esp, 014h
push edi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
je short loc_43dd90
push 03F800000h
push 0A3h
call near ptr _ZN6CStats13IncrementStatEtf
push 03F800000h
push 0150h
push 0
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
loc_43dd90:
mov ax, word ptr ds:[_ZN7CDarkel6StatusE]
db 066h,03Dh,01h,00h ; cmp ax, 1
push ebx
mov bl, byte ptr [esp + 014h]
push esi
je short loc_43ddac
db 066h,03Dh,04h,00h ; cmp ax, 4
jne near ptr loc_43de61
loc_43ddac:
mov esi, dword ptr ds:[_ZN7CDarkel10WeaponTypeE]
cmp esi, 038h
mov edx, dword ptr [esp + 014h]
je short loc_43ddc0
cmp esi, 039h
jne short loc_43ddce
loc_43ddc0:
push esi
push edx
call near ptr _ZN7CDarkel22CheckDamagedWeaponTypeEii
add esp, 8
test al, al
jne short loc_43de05
loc_43ddce:
cmp edx, esi
je short loc_43de05
cmp edx, 033h
je short loc_43de05
cmp edx, 034h
jne short loc_43dde3
cmp esi, 01Ch
je short loc_43de05
jmp short loc_43de61
loc_43dde3:
cmp edx, 031h
jne short loc_43ddef
cmp esi, 032h
je short loc_43de05
jmp short loc_43de61
loc_43ddef:
cmp edx, 032h
jne short loc_43ddfb
cmp esi, 031h
je short loc_43de05
jmp short loc_43de61
loc_43ddfb:
cmp edx, 025h
jne short loc_43de61
cmp esi, 012h
jne short loc_43de61
loc_43de05:
push edi
call near ptr _ZN7CDarkel30ThisPedShouldBeKilledForFrenzyEPK4CPed
add esp, 4
test al, al
je short loc_43de3f
mov al, byte ptr ds:[_ZN7CDarkel13bNeedHeadShotE]
test al, al
je short loc_43de1f
test bl, bl
je short loc_43de3f
loc_43de1f:
mov esi, dword ptr ds:[_ZN7CDarkel11KillsNeededE]
push 03F800000h
push 0
dec esi
push 02Bh
mov ecx, offset AudioEngine
mov dword ptr ds:[_ZN7CDarkel11KillsNeededE], esi
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
loc_43de3f:
cmp dword ptr [edi + 0598h], 6
push 03F800000h
jne short loc_43de54
push 0CEh
jmp short loc_43de59
loc_43de54:
push 0CDh
loc_43de59:
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_43de61:
movsx ecx, word ptr [edi + 022h]
mov esi, dword ptr [esp + 01Ch]
lea eax, [esi + ecx*2]
inc word ptr [eax*2 + _ZN7CDarkel15RegisteredKillsE]
push 03F800000h
push 079h
call near ptr _ZN6CStats13IncrementStatEtf
mov eax, dword ptr [edi + 0470h]
add esp, 8
test ah, 4
je short loc_43de96
inc dword ptr ds:[unk_b78ee0]
jmp short loc_43dea3
loc_43de96:
mov eax, dword ptr [edi + 0598h]
inc dword ptr [eax*4 + _ZN6CStats20PedsKilledOfThisTypeE]
loc_43dea3:
test bl, bl
je short loc_43deb9
push 03F800000h
push 082h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_43deb9:
push 03F800000h
push 0B0h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
test esi, esi
pop esi
pop ebx
jne short loc_43def1
mov edx, dword ptr ds:[_ZN6CWorld7PlayersE]
mov eax, dword ptr [edx + 046Ch]
test ah, 1
jne short loc_43def1
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN9CGangWars20AddKillToProvocationEi
add esp, 4
loc_43def1:
cmp dword ptr [edi + 0598h], 011h
pop edi
jl short loc_43df00
jmp near ptr _ZN9CPopCycle19PlayerKilledADealerEv
loc_43df00:
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_43df04:
dd offset loc_43dcf5
dd offset loc_43dd09
dd offset loc_43dd29
loc_43df10:
db 00h,01h,02h,01h,01h,01h,01h,01h,01h,01h,01h,00h,090h,090h,090h,090h
.text ends
end
