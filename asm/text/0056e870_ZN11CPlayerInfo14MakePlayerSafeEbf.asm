.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion25RemoveAllExplosionsInAreaE7CVectorf:near
extern _ZN10CPlayerPed15ClearAdrenalineEv:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN10CPlayerPed17ClearWeaponTargetEv:near
extern _ZN11CPlayerInfo6GetPosEv:near
extern _ZN12CFireManager15ExtinguishPointE7CVectorf:near
extern _ZN15CProjectileInfo20RemoveAllProjectilesEv:near
extern _ZN16CPedIntelligence10ClearTasksEbb:near
extern _ZN4CPad15StopPadsShakingEv:near
extern _ZN6CWorld22SetAllCarsCanBeDamagedEb:near
extern _ZN6CWorld27ExtinguishAllCarFiresInAreaE7CVectorf:near
extern _ZN6CWorld32StopAllLawEnforcersInTheirTracksEv:near
extern _ZN7CReplay13EnableReplaysEv:near
extern _ZN7CReplay14DisableReplaysEv:near
extern fZero:byte
extern gFireManager:byte
public _ZN11CPlayerInfo14MakePlayerSafeEbf
public loc_56e909
public loc_56e9c2
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo14MakePlayerSafeEbf:
sub esp, 0Ch
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
push edi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov edi, eax
mov al, byte ptr [esp + 018h]
test al, al
mov eax, dword ptr [esi + 4]
mov cl, byte ptr [eax + 01Eh]
je near ptr loc_56e9c2
or cl, 4
mov byte ptr [eax + 01Eh], cl
call near ptr _ZN6CWorld32StopAllLawEnforcersInTheirTracksEv
or byte ptr [edi + 010Eh], 020h
call near ptr _ZN4CPad15StopPadsShakingEv
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 0400000h
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 040000h
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 080000h
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 0800000h
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 0100000h
mov eax, dword ptr [esi]
or dword ptr [eax + 040h], 0200000h
mov eax, dword ptr [esi]
mov eax, dword ptr [eax + 0480h]
and dword ptr [eax + 034h], 0FFFFFFEFh
mov ecx, dword ptr [esi]
call near ptr _ZN10CPlayerPed15ClearAdrenalineEv
fld dword ptr [esi + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_56e909
mov dword ptr [esi + 01Ch], 0
loc_56e909:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 047Ch]
push 0
push 1
call near ptr _ZN16CPedIntelligence10ClearTasksEbb
lea ecx, [esp + 8]
push ecx
mov ecx, esi
call near ptr _ZN11CPlayerInfo6GetPosEv
mov edi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax]
push edi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, offset gFireManager
mov dword ptr [edx + 8], eax
call near ptr _ZN12CFireManager15ExtinguishPointE7CVectorf
lea ecx, [esp + 8]
push ecx
mov ecx, esi
call near ptr _ZN11CPlayerInfo6GetPosEv
mov ecx, dword ptr [eax]
push 0457A0000h
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN10CExplosion25RemoveAllExplosionsInAreaE7CVectorf
call near ptr _ZN15CProjectileInfo20RemoveAllProjectilesEv
push 0
call near ptr _ZN6CWorld22SetAllCarsCanBeDamagedEb
add esp, 014h
lea ecx, [esp + 8]
push ecx
mov ecx, esi
call near ptr _ZN11CPlayerInfo6GetPosEv
mov ecx, dword ptr [eax]
push edi
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
call near ptr _ZN6CWorld27ExtinguishAllCarFiresInAreaE7CVectorf
add esp, 010h
call near ptr _ZN7CReplay14DisableReplaysEv
mov ecx, dword ptr [esi]
call near ptr _ZN10CPlayerPed17ClearWeaponTargetEv
pop edi
pop esi
add esp, 0Ch
ret 8
loc_56e9c2:
and cl, 0FBh
mov byte ptr [eax + 01Eh], cl
and byte ptr [edi + 010Eh], 0DFh
mov eax, dword ptr [esi]
and dword ptr [eax + 040h], 0FFBFFFFFh
mov eax, dword ptr [esi]
and dword ptr [eax + 040h], 0FFFBFFFFh
mov eax, dword ptr [esi]
and dword ptr [eax + 040h], 0FFF7FFFFh
mov eax, dword ptr [esi]
and dword ptr [eax + 040h], 0FF7FFFFFh
mov eax, dword ptr [esi]
and dword ptr [eax + 040h], 0FFEFFFFFh
mov eax, dword ptr [esi]
and dword ptr [eax + 040h], 0FFDFFFFFh
mov esi, dword ptr [esi]
mov eax, dword ptr [esi + 0480h]
mov edx, dword ptr [eax + 034h]
or edx, 010h
push 1
mov dword ptr [eax + 034h], edx
call near ptr _ZN6CWorld22SetAllCarsCanBeDamagedEb
add esp, 4
call near ptr _ZN7CReplay13EnableReplaysEv
pop edi
pop esi
add esp, 0Ch
ret 8
db 090h,090h,090h
.text ends
end
