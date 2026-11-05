.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTheZones__GetDistanceBetweenZones:near
extern _Z15FindPlayerCoorsi:near
extern _ZN8CCarCtrl12InitSequenceEi:near
extern _ZN8CCarCtrl19FindSequenceElementEi:near
extern _ZN9CGangWars13PointOfAttackE:byte
extern _ZN9CGangWars16pZoneToFightOverE:byte
extern _ZN9CGangWars20pZoneInfoToFightOverE:byte
extern _ZN9CGangWars5Gang1E:byte
extern _ZN9CTheZones13ZoneInfoArrayE:byte
extern _ZN9CTheZones19NavigationZoneArrayE:byte
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
extern unk_85862c:byte
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_8598ac:byte
extern unk_8598b0:byte
extern unk_96abcc:byte
extern unk_96abd0:byte
extern unk_ba1df1:byte
extern unk_ba1df2:byte
extern unk_ba37a8:byte
extern unk_ba37b4:byte
public _ZN9CGangWars16PickZoneToAttackEv
public loc_443b30
public loc_443b90
public loc_443c04
public loc_443d01
public loc_443d05
public loc_443d24
public loc_443d38
public loc_443d42
.text segment byte public use32 'CODE'
_ZN9CGangWars16PickZoneToAttackEv:
sub esp, 028h
movzx eax, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
push ebx
push ebp
push esi
push edi
push eax
call near ptr _ZN8CCarCtrl12InitSequenceEi
xor esi, esi
add esp, 4
cmp word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE], si
mov dword ptr [esp + 014h], esi
jbe near ptr loc_443d38
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_443b30:
push esi
call near ptr _ZN8CCarCtrl19FindSequenceElementEi
shl eax, 5
mov edx, eax
mov ax, word ptr [edx + unk_ba37b4]
add esp, 4
test ax, ax
mov dword ptr [esp + 01Ch], edx
je near ptr loc_443d24
movzx ebx, ax
imul ebx, ebx, 011h
movzx ecx, byte ptr [ebx + unk_ba1df2]
movzx eax, byte ptr [ebx + _ZN9CTheZones13ZoneInfoArrayE]
add ecx, eax
cmp ecx, 014h
jl near ptr loc_443d24
cmp word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE], 0
mov dword ptr [esp + 010h], 0
jbe near ptr loc_443d24
mov esi, offset unk_ba37a8
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_443b90:
mov cx, word ptr [esi + 0Ch]
test cx, cx
je near ptr loc_443d05
movsx eax, word ptr [esi]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 041h
je short loc_443c04
movsx eax, word ptr [esi + 6]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 5
jnp short loc_443c04
movsx eax, word ptr [esi + 2]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8598ac]
fnstsw ax
test ah, 041h
je short loc_443c04
movsx eax, word ptr [esi + 8]
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_8598ac]
fnstsw ax
test ah, 5
jp near ptr loc_443d05
loc_443c04:
movzx edi, cx
imul edi, edi, 011h
cmp byte ptr [edi + unk_ba1df1], 0Fh
jbe near ptr loc_443d05
lea ebp, [esi - 010h]
lea ecx, [edx + _ZN9CTheZones19NavigationZoneArrayE]
push ebp
push ecx
call near ptr CTheZones__GetDistanceBetweenZones
fcomp dword ptr ds:[unk_85862c]
add esp, 8
fnstsw ax
test ah, 5
jp near ptr loc_443d01
mov dl, byte ptr [ebx + _ZN9CTheZones13ZoneInfoArrayE]
xor eax, eax
cmp byte ptr [ebx + unk_ba1df2], dl
mov dword ptr ds:[_ZN9CGangWars16pZoneToFightOverE], ebp
lea ecx, [edi + _ZN9CTheZones13ZoneInfoArrayE]
mov dword ptr ds:[_ZN9CGangWars20pZoneInfoToFightOverE], ecx
mov dword ptr [esp + 028h], 041200000h
push -1
sbb eax, eax
and eax, 0FFFFFFFEh
add eax, 2
mov dword ptr ds:[_ZN9CGangWars5Gang1E], eax
movsx eax, word ptr [esi]
movsx edx, word ptr [esi + 6]
movsx ecx, word ptr [esi + 8]
add edx, eax
mov dword ptr [esp + 01Ch], edx
movsx edx, word ptr [esi + 2]
fild dword ptr [esp + 01Ch]
add ecx, edx
mov edx, dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr ds:[unk_96abd0], edx
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
fild dword ptr [esp + 01Ch]
mov dword ptr ds:[_ZN9CGangWars13PointOfAttackE], eax
lea eax, [esp + 030h]
push eax
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr ds:[unk_96abcc], ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr ds:[_ZN9CGangWars13PointOfAttackE]
fsub dword ptr [eax]
add esp, 8
fld dword ptr ds:[unk_96abcc]
fsub dword ptr [eax + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
je short loc_443d42
loc_443d01:
mov edx, dword ptr [esp + 01Ch]
loc_443d05:
mov eax, dword ptr [esp + 010h]
movzx ecx, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
inc eax
add esi, 020h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_443b90
mov esi, dword ptr [esp + 014h]
loc_443d24:
movzx edx, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
inc esi
cmp esi, edx
mov dword ptr [esp + 014h], esi
jl near ptr loc_443b30
loc_443d38:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 028h
ret
loc_443d42:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h
.text ends
end
