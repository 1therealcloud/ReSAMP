.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GangColorsBlue:byte
extern GangColorsGreen:byte
extern GangColorsRed:byte
extern _ZN9CGangWars26CanPlayerStartAGangWarHereEP9CZoneInfo:near
extern _ZN9CTheZones22TotalNumberOfZoneInfosE:byte
extern unk_8d1345:byte
extern unk_8d1346:byte
extern unk_8d1351:byte
extern unk_8d1352:byte
extern unk_8d135d:byte
extern unk_8d135e:byte
extern unk_ba1df2:byte
public _ZN9CTheZones24FillZonesWithGangColoursEb
public loc_572470
public loc_572512
public loc_572517
public loc_572527
public loc_57253a
public loc_57253d
public loc_572547
public loc_57257e
.text segment byte public use32 'CODE'
_ZN9CTheZones24FillZonesWithGangColoursEb:
sub esp, 8
cmp word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE], 0
mov dword ptr [esp + 4], 0
jbe near ptr loc_57257e
push ebx
push ebp
push esi
push edi
mov edi, offset unk_ba1df2
jmp short loc_572470
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
jmp short loc_572470
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_572470:
movzx eax, byte ptr [edi - 1]
movzx esi, byte ptr [edi - 2]
movzx ebp, byte ptr ds:[GangColorsRed]
movzx edx, byte ptr ds:[unk_8d1345]
imul ebp, esi
movzx ebx, byte ptr ds:[GangColorsGreen]
imul edx, eax
movzx ecx, byte ptr ds:[GangColorsBlue]
imul ebx, esi
add ebp, edx
imul ecx, esi
movzx edx, byte ptr ds:[unk_8d1351]
imul edx, eax
add ebx, edx
movzx edx, byte ptr ds:[unk_8d135d]
imul edx, eax
add ecx, edx
movzx edx, byte ptr ds:[unk_8d1346]
add esi, eax
movzx eax, byte ptr [edi]
imul edx, eax
add ebp, edx
movzx edx, byte ptr ds:[unk_8d1352]
imul edx, eax
add ebx, edx
movzx edx, byte ptr ds:[unk_8d135e]
imul edx, eax
add esi, eax
add ecx, edx
test esi, esi
mov dword ptr [esp + 010h], ecx
je short loc_572512
mov al, byte ptr [esp + 01Ch]
test al, al
jne short loc_572512
lea eax, [edi - 2]
push eax
call near ptr _ZN9CGangWars26CanPlayerStartAGangWarHereEP9CZoneInfo
mov ecx, dword ptr [esp + 014h]
add esp, 4
test al, al
je short loc_572512
mov al, byte ptr [edi + 0Dh]
and al, 0BFh
or al, 020h
jmp short loc_572517
loc_572512:
mov al, byte ptr [edi + 0Dh]
and al, 09Fh
loc_572517:
mov byte ptr [edi + 0Dh], al
lea eax, [esi + esi*2]
cmp eax, 078h
jle short loc_572527
mov eax, 078h
loc_572527:
test esi, esi
mov byte ptr [edi + 0Ch], al
je short loc_57253d
cmp al, 037h
movzx eax, al
ja short loc_57253a
mov eax, 037h
loc_57253a:
mov byte ptr [edi + 0Ch], al
loc_57253d:
cmp esi, 1
jg short loc_572547
mov esi, 1
loc_572547:
mov eax, ebp
cdq
idiv esi
add edi, 011h
mov byte ptr [edi - 8], al
mov eax, ebx
cdq
idiv esi
mov byte ptr [edi - 7], al
mov eax, ecx
cdq
idiv esi
movzx ecx, word ptr ds:[_ZN9CTheZones22TotalNumberOfZoneInfosE]
mov byte ptr [edi - 6], al
mov eax, dword ptr [esp + 014h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 014h], eax
jl near ptr loc_572470
pop edi
pop esi
pop ebp
pop ebx
loc_57257e:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
