.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CGangWars14aSpecificZonesE:byte
extern _ZN9CGangWars16NumSpecificZonesE:byte
extern _ZN9CGangWars16bTrainingMissionE:byte
extern _ZN9CGangWars19ZoneInfoForTrainingE:byte
extern _ZN9CTheZones13ZoneInfoArrayE:byte
extern unk_ba37b4:byte
public _ZN9CGangWars26CanPlayerStartAGangWarHereEP9CZoneInfo
public loc_443fa2
public loc_443fb6
public loc_443fd9
public loc_443fdd
.text segment byte public use32 'CODE'
_ZN9CGangWars26CanPlayerStartAGangWarHereEP9CZoneInfo:
mov al, byte ptr ds:[_ZN9CGangWars16bTrainingMissionE]
test al, al
push esi
je short loc_443fa2
mov eax, dword ptr ds:[_ZN9CGangWars19ZoneInfoForTrainingE]
mov ecx, dword ptr [esp + 8]
imul eax, eax, 011h
add eax, offset _ZN9CTheZones13ZoneInfoArrayE
cmp ecx, eax
sete al
pop esi
ret
loc_443fa2:
mov ecx, dword ptr ds:[_ZN9CGangWars16NumSpecificZonesE]
test ecx, ecx
je short loc_443fdd
xor eax, eax
test ecx, ecx
jle short loc_443fd9
mov edx, dword ptr [esp + 8]
loc_443fb6:
mov esi, dword ptr [eax*4 + _ZN9CGangWars14aSpecificZonesE]
shl esi, 5
movzx esi, word ptr [esi + unk_ba37b4]
imul esi, esi, 011h
add esi, offset _ZN9CTheZones13ZoneInfoArrayE
cmp edx, esi
je short loc_443fdd
inc eax
cmp eax, ecx
jl short loc_443fb6
loc_443fd9:
xor al, al
pop esi
ret
loc_443fdd:
mov al, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
