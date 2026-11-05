.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN9CGangWars11ProvocationE:byte
extern _ZN9CGangWars14aSpecificZonesE:byte
extern _ZN9CGangWars16NumSpecificZonesE:byte
extern _ZN9CGangWars32bCanTriggerGangWarWhenOnAMissionE:byte
extern fOne:byte
extern unk_ba1de9:byte
extern unk_ba37b4:byte
public _ZN9CGangWars20AddKillToProvocationEi
public loc_443964
public loc_443972
public loc_443982
public loc_4439a9
public loc_4439bb
.text segment byte public use32 'CODE'
_ZN9CGangWars20AddKillToProvocationEi:
mov al, byte ptr ds:[_ZN9CGangWars32bCanTriggerGangWarWhenOnAMissionE]
test al, al
push ebx
push esi
jne short loc_443964
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne short loc_4439bb
loc_443964:
mov edx, dword ptr [esp + 0Ch]
cmp edx, 7
je short loc_443972
cmp edx, 9
jne short loc_4439bb
loc_443972:
mov ecx, dword ptr ds:[_ZN9CGangWars16NumSpecificZonesE]
test ecx, ecx
je short loc_4439a9
xor eax, eax
test ecx, ecx
jle short loc_4439bb
loc_443982:
mov esi, dword ptr [eax*4 + _ZN9CGangWars14aSpecificZonesE]
shl esi, 5
movzx esi, word ptr [esi + unk_ba37b4]
imul esi, esi, 011h
mov bl, byte ptr [esi + edx*1 + unk_ba1de9]
test bl, bl
ja short loc_4439a9
inc eax
cmp eax, ecx
jl short loc_443982
pop esi
pop ebx
ret
loc_4439a9:
fld dword ptr ds:[_ZN9CGangWars11ProvocationE]
fadd dword ptr ds:[fOne]
fstp dword ptr ds:[_ZN9CGangWars11ProvocationE]
loc_4439bb:
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
