.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN4CPed14GetWeaponSkillEv:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN7CDarkel13FrenzyOnGoingEv:near
extern __ftol2:near
extern aD:byte
extern aDD_1:byte
extern gGxtString:byte
extern gString:byte
extern sprintf:near
extern unk_858c24:byte
extern unk_858cb0:byte
extern unk_85951c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_863c20:byte
extern unk_c17044:byte
extern unk_c17048:byte
public CHud__DrawWeaponAmmo
public loc_58943a
public loc_58944d
public loc_589461
public loc_589477
public loc_58947b
public loc_58948e
public loc_5895ae
public loc_589640
public loc_589642
.text segment byte public use32 'CODE'
CHud__DrawWeaponAmmo:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov esi, dword ptr [eax + edi*1 + 05ACh]
mov ebx, dword ptr [eax + edi*1 + 05A0h]
add eax, edi
mov ecx, edi
call near ptr _ZN4CPed14GetWeaponSkillEv
push eax
push ebx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movsx eax, word ptr [eax + 020h]
add esp, 8
cmp eax, 1
jle near ptr loc_58947b
cmp eax, 03E8h
jge near ptr loc_58947b
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
lea eax, [ecx + edi*1]
cmp dword ptr [eax + 05A0h], 025h
jne short loc_589461
mov ebx, dword ptr [eax + 05A8h]
mov ecx, esi
sub ecx, ebx
mov eax, 066666667h
imul ecx
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
cmp edx, 0270Fh
mov ecx, 0270Fh
jg short loc_58943a
mov ecx, edx
loc_58943a:
mov eax, 066666667h
imul ebx
sar edx, 2
mov eax, edx
shr eax, 01Fh
add edx, eax
push edx
push ecx
loc_58944d:
push offset aDD_1
push offset gString
call near ptr sprintf
add esp, 010h
jmp short loc_58948e
loc_589461:
mov ecx, dword ptr [eax + 05A8h]
mov eax, esi
sub eax, ecx
cmp eax, 0270Fh
jle short loc_589477
mov eax, 0270Fh
loc_589477:
push ecx
push eax
jmp short loc_58944d
loc_58947b:
push esi
push offset aD
push offset gString
call near ptr sprintf
add esp, 0Ch
loc_58948e:
push offset gGxtString
push offset gString
call near ptr _Z14AsciiToGxtCharPKcPc
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
add esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858cb0]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858c24]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17044]
add esp, 8
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85951c]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 1
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 020h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push 1
call near ptr _ZN5CFont12SetFontStyleEh
movsx edx, byte ptr [edi + 0718h]
imul edx, edx, 01Ch
sub esi, dword ptr [edx + edi*1 + 05A8h]
mov dword ptr [esp + 018h], esi
add esp, 8
fild dword ptr [esp + 010h]
fld dword ptr ds:[unk_863c20]
fcomp st(1)
fnstsw ax
test ah, 5
jnp near ptr loc_589640
fcomp dword ptr ds:[unk_863c20]
fnstsw ax
test ah, 044h
jnp near ptr loc_589642
call near ptr _ZN7CDarkel13FrenzyOnGoingEv
test al, al
jne near ptr loc_589642
movsx eax, byte ptr [edi + 0718h]
imul eax, eax, 01Ch
mov eax, dword ptr [eax + edi*1 + 05A0h]
test eax, eax
je near ptr loc_589642
cmp eax, 028h
je near ptr loc_589642
cmp eax, 0Ah
jl short loc_5895ae
cmp eax, 010h
jl near ptr loc_589642
loc_5895ae:
cmp eax, 02Eh
je near ptr loc_589642
push 1
push eax
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax]
add esp, 8
cmp ecx, 5
je short loc_589642
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
mov edx, dword ptr [ecx + edi*1 + 05A0h]
push 1
push edx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 014h]
add esp, 8
cmp ecx, 1
jle short loc_589642
fld dword ptr [esp + 01Ch]
call near ptr __ftol2
mov ecx, offset HudColour
push eax
push 3
lea eax, [esp + 018h]
push eax
call near ptr _ZN11CHudColours6GetRGBEhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr [esp + 01Ch]
add esp, 4
push offset gGxtString
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 020h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 4
pop edi
pop esi
pop ebx
ret
loc_589640:
fstp st(0)
loc_589642:
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 4
pop edi
pop esi
pop ebx
ret
.text ends
end
