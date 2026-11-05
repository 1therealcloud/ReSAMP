.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CStats12SetStatValueEtf:near
extern _ZN9CGangWars11GangRatingsE:byte
extern _ZN9CGangWars18GangRatingStrengthE:byte
extern _ZN9CGangWars31TerritoryUnderControlPercentageE:byte
extern _ZN9CTheZones13ZoneInfoArrayE:byte
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
extern unk_96ab30:byte
extern unk_96ab34:byte
extern unk_96ab3c:byte
extern unk_96ab40:byte
extern unk_ba1df1:byte
extern unk_ba1df2:byte
extern unk_ba37b4:byte
public _ZN9CGangWars37UpdateTerritoryUnderControlPercentageEv
public loc_443e10
public loc_443e3f
public loc_443e4d
public loc_443e53
public loc_443e54
public loc_443e6e
public loc_443ea7
public loc_443eb8
public loc_443ee4
public loc_443f28
public loc_443f3c
public loc_443f4e
.text segment byte public use32 'CODE'
_ZN9CGangWars37UpdateTerritoryUnderControlPercentageEv:
sub esp, 0Ch
movzx eax, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
push ebx
push ebp
push esi
xor esi, esi
xor ebp, ebp
xor ebx, ebx
test eax, eax
push edi
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 014h], ebp
mov dword ptr [esp + 010h], ebx
jle short loc_443e6e
mov edi, offset unk_ba37b4
mov dword ptr [esp + 018h], eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_443e10:
mov ax, word ptr [edi]
test ax, ax
je short loc_443e54
movzx eax, ax
imul eax, eax, 011h
mov dl, byte ptr [eax + unk_ba1df2]
mov bl, byte ptr [eax + _ZN9CTheZones13ZoneInfoArrayE]
movzx eax, byte ptr [eax + unk_ba1df1]
movzx ecx, bl
movzx ebp, dl
add ecx, ebp
jne short loc_443e3f
test eax, eax
je short loc_443e54
loc_443e3f:
cmp ecx, eax
jle short loc_443e53
db 03Ah,0DAh ; cmp bl, dl
jbe short loc_443e4d
inc dword ptr [esp + 014h]
jmp short loc_443e54
loc_443e4d:
inc dword ptr [esp + 010h]
jmp short loc_443e54
loc_443e53:
inc esi
loc_443e54:
mov eax, dword ptr [esp + 018h]
add edi, 020h
dec eax
mov dword ptr [esp + 018h], eax
jne short loc_443e10
mov ebx, dword ptr [esp + 010h]
mov ebp, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], esi
loc_443e6e:
fild dword ptr [esp + 018h]
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
push eax
push 0ECh
call near ptr _ZN6CStats12SetStatValueEtf
push 0EDh
call near ptr _ZN6CStats12GetStatValueEt
fcomp dword ptr [esp + 01Ch]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_443ea7
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esp + 018h], ecx
jmp short loc_443eb8
loc_443ea7:
push 0EDh
call near ptr _ZN6CStats12GetStatValueEt
fstp dword ptr [esp + 01Ch]
add esp, 4
loc_443eb8:
mov edx, dword ptr [esp + 018h]
push edx
push 0EDh
call near ptr _ZN6CStats12SetStatValueEtf
lea eax, [ebx + ebp*1]
add eax, esi
add esp, 8
test eax, eax
mov dword ptr [esp + 018h], eax
jne short loc_443ee4
pop edi
pop esi
pop ebp
mov dword ptr ds:[_ZN9CGangWars31TerritoryUnderControlPercentageE], eax
pop ebx
add esp, 0Ch
ret
loc_443ee4:
fild dword ptr [esp + 018h]
mov eax, ebp
mov edi, 1
xor ecx, ecx
fdivr dword ptr [esp + 010h]
mov dword ptr ds:[unk_96ab40], 2
mov ebp, dword ptr ds:[unk_96ab40]
mov dword ptr ds:[_ZN9CGangWars11GangRatingsE], edi
mov dword ptr ds:[_ZN9CGangWars18GangRatingStrengthE], esi
mov dword ptr ds:[unk_96ab3c], ecx
mov dword ptr ds:[unk_96ab30], eax
mov dword ptr ds:[unk_96ab34], ebx
fstp dword ptr ds:[_ZN9CGangWars31TerritoryUnderControlPercentageE]
loc_443f28:
xor dl, dl
cmp esi, eax
jge short loc_443f3c
mov edx, edi
mov edi, ecx
mov ecx, edx
mov edx, esi
mov esi, eax
mov eax, edx
mov dl, 1
loc_443f3c:
cmp eax, ebx
jge short loc_443f4e
mov edx, ecx
mov ecx, ebp
mov ebp, edx
mov edx, eax
mov eax, ebx
mov ebx, edx
jmp short loc_443f28
loc_443f4e:
test dl, dl
jne short loc_443f28
mov dword ptr ds:[_ZN9CGangWars11GangRatingsE], edi
pop edi
mov dword ptr ds:[_ZN9CGangWars18GangRatingStrengthE], esi
pop esi
mov dword ptr ds:[unk_96ab40], ebp
pop ebp
mov dword ptr ds:[unk_96ab34], ebx
mov dword ptr ds:[unk_96ab30], eax
mov dword ptr ds:[unk_96ab3c], ecx
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h
.text ends
end
