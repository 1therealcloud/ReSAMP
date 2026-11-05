.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Scale:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN4CPad12HornJustDownEv:near
extern _ZN9CPhysical14ApplyMoveForceE7CVector:near
extern _ZN9CPhysical14ApplyTurnForceE7CVectorS0_:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858c58:byte
extern unk_858fcc:byte
extern unk_870fd0:byte
public _ZN11CAutomobile16BoostJumpControlEv
public loc_6a3bc3
.text segment byte public use32 'CODE'
_ZN11CAutomobile16BoostJumpControlEv:
sub esp, 024h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0460h]
test ecx, ecx
push edi
je near ptr loc_6a3bc3
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_6a3bc3
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
test eax, eax
je near ptr loc_6a3bc3
mov ecx, dword ptr [esi + 0460h]
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ecx, eax
call near ptr _ZN4CPad12HornJustDownEv
test al, al
je near ptr loc_6a3bc3
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6a3bc3
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6a3bc3
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6a3bc3
fld dword ptr [esi + 07D4h]
fcomp dword ptr ds:[unk_870fd0]
fnstsw ax
test ah, 5
jp near ptr loc_6a3bc3
fld dword ptr [esi + 08Ch]
lea eax, [esp + 0Ch]
fmul dword ptr ds:[unk_858fcc]
push eax
push ecx
lea ecx, [esp + 020h]
fstp dword ptr [esp]
push ecx
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 03F800000h
call near ptr CVector__Scale
mov ecx, dword ptr [eax]
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 4], ecx
mov ecx, esi
mov dword ptr [edx + 8], eax
call near ptr _ZN9CPhysical14ApplyMoveForceE7CVector
mov ebx, dword ptr [esi + 014h]
lea ecx, [ebx + 010h]
push ecx
lea edx, [esp + 01Ch]
push 03F800000h
push edx
call near ptr CVector__Scale
fld dword ptr [esi + 090h]
fmul dword ptr ds:[unk_858c58]
add esp, 0Ch
add ebx, 020h
push ebx
push ecx
mov edi, eax
fstp dword ptr [esp]
lea eax, [esp + 02Ch]
push eax
call near ptr CVector__Scale
mov edx, dword ptr [edi]
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [edi + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [edi + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyTurnForceE7CVectorS0_
loc_6a3bc3:
pop edi
pop esi
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
