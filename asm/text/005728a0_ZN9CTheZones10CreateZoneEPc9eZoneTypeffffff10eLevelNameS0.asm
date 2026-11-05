.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTheZones12MapZoneArrayE:byte
extern _ZN9CTheZones19NavigationZoneArrayE:byte
extern _ZN9CTheZones21TotalNumberOfMapZonesE:byte
extern _ZN9CTheZones25AssignZoneInfoForThisZoneEt:near
extern _ZN9CTheZones28TotalNumberOfNavigationZonesE:byte
extern __ftol2:near
extern strncpy:near
extern unk_ba1910:byte
extern unk_ba1918:byte
extern unk_ba191a:byte
extern unk_ba191c:byte
extern unk_ba191e:byte
extern unk_ba1920:byte
extern unk_ba1922:byte
extern unk_ba1926:byte
extern unk_ba1927:byte
extern unk_ba37a0:byte
extern unk_ba37a8:byte
extern unk_ba37aa:byte
extern unk_ba37ac:byte
extern unk_ba37ae:byte
extern unk_ba37b0:byte
extern unk_ba37b2:byte
extern unk_ba37b6:byte
extern unk_ba37b7:byte
public _ZN9CTheZones10CreateZoneEPc9eZoneTypeffffff10eLevelNameS0_
public loc_5728c2
public loc_5728e1
public loc_572900
public loc_572910
public loc_572923
public loc_572931
public loc_572935
public loc_572953
public loc_572966
public loc_572974
public loc_572978
public loc_5729d0
public loc_5729f0
public loc_572a79
public loc_572aa0
public loc_572ac0
public loc_572b52
public loc_572b53
.text segment byte public use32 'CODE'
_ZN9CTheZones10CreateZoneEPc9eZoneTypeffffff10eLevelNameS0_:
fld dword ptr [esp + 0Ch]
sub esp, 010h
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 041h
jne short loc_5728c2
fld dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
mov dword ptr [esp + 01Ch], eax
loc_5728c2:
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_5728e1
fld dword ptr [esp + 020h]
mov ecx, dword ptr [esp + 02Ch]
fstp dword ptr [esp + 02Ch]
mov dword ptr [esp + 020h], ecx
loc_5728e1:
fld dword ptr [esp + 024h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne short loc_572900
fld dword ptr [esp + 024h]
mov edx, dword ptr [esp + 030h]
fstp dword ptr [esp + 030h]
mov dword ptr [esp + 024h], edx
loc_572900:
push ebx
push esi
mov esi, dword ptr [esp + 01Ch]
mov eax, esi
lea edx, [eax + 1]
jmp short loc_572910
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_572910:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_572910
sub eax, edx
test ax, ax
jbe short loc_572935
mov ecx, esi
movzx edx, ax
loc_572923:
mov al, byte ptr [ecx]
cmp al, 061h
jb short loc_572931
cmp al, 07Ah
ja short loc_572931
sub al, 020h
mov byte ptr [ecx], al
loc_572931:
inc ecx
dec edx
jne short loc_572923
loc_572935:
push 7
lea eax, [esp + 0Ch]
push esi
push eax
call near ptr strncpy
mov esi, dword ptr [esp + 04Ch]
mov eax, esi
add esp, 0Ch
mov byte ptr [esp + 0Fh], 0
lea edx, [eax + 1]
loc_572953:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_572953
sub eax, edx
test ax, ax
jbe short loc_572978
mov ecx, esi
movzx edx, ax
loc_572966:
mov al, byte ptr [ecx]
cmp al, 061h
jb short loc_572974
cmp al, 07Ah
ja short loc_572974
sub al, 020h
mov byte ptr [ecx], al
loc_572974:
inc ecx
dec edx
jne short loc_572966
loc_572978:
push 7
lea ecx, [esp + 014h]
push esi
push ecx
call near ptr strncpy
mov ebx, dword ptr [esp + 02Ch]
add esp, 0Ch
test ebx, ebx
mov byte ptr [esp + 017h], 0
jl near ptr loc_572b53
cmp ebx, 1
push edi
jle near ptr loc_572a79
cmp ebx, 3
jne near ptr loc_572b52
movzx ecx, word ptr ds:[_ZN9CTheZones21TotalNumberOfMapZonesE]
mov esi, ecx
shl ecx, 5
lea edi, [esp + 0Ch]
mov edx, ecx
shl esi, 5
sub edx, edi
lea eax, [esp + 0Ch]
lea edi, [edx + _ZN9CTheZones12MapZoneArrayE]
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5729d0:
mov dl, byte ptr [eax]
mov byte ptr [edi + eax*1], dl
inc eax
test dl, dl
jne short loc_5729d0
lea edx, [esp + 014h]
sub ecx, edx
lea eax, [esp + 014h]
lea edx, [ecx + unk_ba1910]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5729f0:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_5729f0
fld dword ptr [esp + 028h]
mov byte ptr [esi + unk_ba1926], 3
call near ptr __ftol2
fld dword ptr [esp + 02Ch]
mov word ptr [esi + unk_ba1918], ax
call near ptr __ftol2
fld dword ptr [esp + 030h]
mov word ptr [esi + unk_ba191a], ax
call near ptr __ftol2
fld dword ptr [esp + 034h]
mov word ptr [esi + unk_ba191c], ax
call near ptr __ftol2
fld dword ptr [esp + 038h]
mov word ptr [esi + unk_ba191e], ax
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
mov word ptr [esi + unk_ba1920], ax
call near ptr __ftol2
inc word ptr ds:[_ZN9CTheZones21TotalNumberOfMapZonesE]
mov word ptr [esi + unk_ba1922], ax
mov al, byte ptr [esp + 040h]
pop edi
mov byte ptr [esi + unk_ba1927], al
pop esi
pop ebx
add esp, 010h
ret
loc_572a79:
push ebp
mov bp, word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE]
movzx ecx, bp
mov esi, ecx
shl ecx, 5
lea edi, [esp + 010h]
mov edx, ecx
shl esi, 5
sub edx, edi
lea eax, [esp + 010h]
lea edi, [edx + _ZN9CTheZones19NavigationZoneArrayE]
mov edi, edi
loc_572aa0:
mov dl, byte ptr [eax]
mov byte ptr [edi + eax*1], dl
inc eax
test dl, dl
jne short loc_572aa0
lea edx, [esp + 018h]
sub ecx, edx
lea eax, [esp + 018h]
lea edx, [ecx + unk_ba37a0]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_572ac0:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_572ac0
fld dword ptr [esp + 02Ch]
mov byte ptr [esi + unk_ba37b6], bl
call near ptr __ftol2
fld dword ptr [esp + 030h]
mov word ptr [esi + unk_ba37a8], ax
call near ptr __ftol2
fld dword ptr [esp + 034h]
mov word ptr [esi + unk_ba37aa], ax
call near ptr __ftol2
fld dword ptr [esp + 038h]
mov word ptr [esi + unk_ba37ac], ax
call near ptr __ftol2
fld dword ptr [esp + 03Ch]
mov word ptr [esi + unk_ba37ae], ax
call near ptr __ftol2
fld dword ptr [esp + 040h]
mov word ptr [esi + unk_ba37b0], ax
call near ptr __ftol2
xor ecx, ecx
mov cx, bp
mov word ptr [esi + unk_ba37b2], ax
mov al, byte ptr [esp + 044h]
mov byte ptr [esi + unk_ba37b7], al
push ecx
call near ptr _ZN9CTheZones25AssignZoneInfoForThisZoneEt
add esp, 4
inc bp
mov word ptr ds:[_ZN9CTheZones28TotalNumberOfNavigationZonesE], bp
pop ebp
loc_572b52:
pop edi
loc_572b53:
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
