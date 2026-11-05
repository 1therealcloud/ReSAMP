.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z15FindPlayerCoorsi:near
extern _ZN11CTheScripts18bPlayerIsOffTheMapE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN9CTheZones11m_CurrLevelE:byte
extern _ZN9CTheZones13ZonesRevealedE:byte
extern _ZN9CTheZones20GetLevelFromPositionEPK7CVector:near
extern _ZN9CTheZones30GetCurrentZoneLockedOrUnlockedEff:near
extern __ftol2:near
extern unk_859a94:byte
extern unk_865060:byte
extern unk_ba3739:byte
public _ZN9CTheZones24SetCurrentZoneAsUnlockedEv
public loc_572896
.text segment byte public use32 'CODE'
_ZN9CTheZones24SetCurrentZoneAsUnlockedEv:
sub esp, 0Ch
db 08Dh,044h,024h,00h ; lea eax, [esp]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 8]
push ecx
call near ptr _ZN9CTheZones20GetLevelFromPositionEPK7CVector
mov dword ptr ds:[_ZN9CTheZones11m_CurrLevelE], eax
mov al, byte ptr ds:[_ZN11CTheScripts18bPlayerIsOffTheMapE]
add esp, 0Ch
test al, al
jne short loc_572896
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_572896
mov edx, dword ptr [esp + 4]
db 08Bh,044h,024h,00h ; mov eax, dword ptr [esp]
push edx
push eax
call near ptr _ZN9CTheZones30GetCurrentZoneLockedOrUnlockedEff
add esp, 8
test al, al
jne short loc_572896
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
push esi
fadd dword ptr ds:[unk_859a94]
fmul dword ptr ds:[unk_865060]
call near ptr __ftol2
fld dword ptr [esp + 8]
fadd dword ptr ds:[unk_859a94]
movzx eax, al
lea ecx, [eax + eax*4]
shl ecx, 1
fmul dword ptr ds:[unk_865060]
mov esi, ecx
call near ptr __ftol2
movzx edx, al
mov eax, dword ptr ds:[_ZN9CTheZones13ZonesRevealedE]
sub esi, edx
inc eax
mov byte ptr [esi + unk_ba3739], 1
mov dword ptr ds:[_ZN9CTheZones13ZonesRevealedE], eax
pop esi
loc_572896:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
