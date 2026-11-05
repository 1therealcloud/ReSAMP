.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Add:near
extern TheCamera:byte
extern _Z16FindPlayerWantedi:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN4CPed14ProcessControlEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb:near
extern _ZN7CCamera18GetGameCamPositionEv:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN7CWeapon6UpdateEP4CPed:near
public _ZN7CCopPed14ProcessControlEv
public loc_5de18d
public loc_5de1f6
public loc_5de21b
public loc_5de25c
public loc_5de25f
public loc_5de2af
.text segment byte public use32 'CODE'
_ZN7CCopPed14ProcessControlEv:
sub esp, 048h
push esi
push -1
mov esi, ecx
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 02Ch]
add esp, 4
test ecx, ecx
je short loc_5de18d
mov ecx, dword ptr [esi + 047Ch]
cmp dword ptr [ecx + 0B4h], 7
jne short loc_5de18d
push 1
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
loc_5de18d:
mov ecx, esi
call near ptr _ZN4CPed14ProcessControlEv
mov eax, dword ptr [esi + 01Ch]
shr eax, 6
test al, 1
jne near ptr loc_5de2af
cmp dword ptr [esi + 0530h], 037h
je near ptr loc_5de2af
movsx ecx, byte ptr [esi + 0718h]
imul ecx, ecx, 01Ch
push esi
lea ecx, [ecx + esi*1 + 05A0h]
call near ptr _ZN7CWeapon6UpdateEP4CPed
cmp dword ptr [esi + 0530h], 036h
je near ptr loc_5de2af
mov eax, dword ptr [esi + 071Ch]
test eax, eax
je short loc_5de1f6
push 0
push 0
push 0
push 03F800000h
push 0
push 0DCh
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_5de1f6:
mov al, byte ptr [esi + 079Dh]
test al, al
je near ptr loc_5de2af
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
jne short loc_5de21b
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 054h]
pop esi
add esp, 048h
ret
loc_5de21b:
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
xor eax, eax
mov ax, word ptr [esi + 020h]
add eax, ecx
and eax, 01Fh
cmp al, 011h
jne short loc_5de2af
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 4], 0
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 0Ch], 0
mov dword ptr [esp + 010h], 03F333333h
je short loc_5de25c
add eax, 030h
jmp short loc_5de25f
loc_5de25c:
lea eax, [esi + 4]
loc_5de25f:
push 0
push 0
push 0
push 0
push 0
push 0
push 0
push 1
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 044h]
push edx
lea ecx, [esp + 030h]
push ecx
push eax
lea edx, [esp + 044h]
push edx
call near ptr CVector__Add
add esp, 0Ch
push eax
mov ecx, offset TheCamera
call near ptr _ZN7CCamera18GetGameCamPositionEv
push eax
call near ptr _ZN6CWorld18ProcessLineOfSightERK7CVectorS2_R9CColPointRP7CEntitybbbbbbbb
mov eax, dword ptr [esp + 034h]
add esp, 030h
test eax, eax
je short loc_5de2af
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 054h]
loc_5de2af:
pop esi
add esp, 048h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
