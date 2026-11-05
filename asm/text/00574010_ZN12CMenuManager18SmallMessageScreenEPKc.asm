.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern TheText:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14GetNumberLinesEffPt:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern __ftol2:near
extern aCderror:byte
extern aNocd:byte
extern aOpencd:byte
extern aWrongcd:byte
extern strcasecmp:near
extern unk_858a20:byte
extern unk_858a48:byte
extern unk_858b8c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85eed4:byte
extern unk_865038:byte
extern unk_865284:byte
extern unk_865288:byte
extern unk_86528c:byte
extern unk_865290:byte
extern unk_865294:byte
extern unk_865298:byte
extern unk_86529c:byte
extern unk_8652a0:byte
extern unk_8652a4:byte
extern unk_8652a8:byte
extern unk_8652ac:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c1b362:byte
extern unk_c1b36c:byte
public _ZN12CMenuManager18SmallMessageScreenEPKc
public loc_574090
public loc_5740a0
public loc_5740b6
public loc_5740c6
public loc_5740ea
public loc_5740f6
public loc_57410a
public loc_574116
public loc_574122
public loc_57412e
public loc_57413d
public loc_574149
public loc_5741aa
public loc_5741ba
public loc_5741d0
public loc_5741e0
public loc_574225
public loc_57423f
public loc_574252
public loc_57425e
public loc_57426a
public loc_57426f
public loc_5742d1
public loc_5742df
public loc_5742f5
public loc_574305
.text segment byte public use32 'CODE'
_ZN12CMenuManager18SmallMessageScreenEPKc:
sub esp, 018h
push esi
push edi
push 0
push 0
mov esi, ecx
call near ptr _ZN5CFont13SetBackgroundEhh
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 1
call near ptr _ZN5CFont12SetFontStyleEh
fild dword ptr ds:[unk_c17044]
add esp, 0Ch
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_8652ac]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
add esp, 8
push 4
lea eax, [esp + 010h]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 0
call near ptr _ZN5CFont21SetDropShadowPositionEa
mov eax, dword ptr ds:[unk_c17048]
mov edi, 01C0h
add esp, 8
cmp eax, edi
jne short loc_574090
mov dword ptr [esp + 8], 03F800000h
jmp short loc_5740a0
loc_574090:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 8]
loc_5740a0:
cmp dword ptr ds:[unk_c17044], 0280h
jne short loc_5740b6
mov dword ptr [esp + 0Ch], 03F0F5C29h
jmp short loc_5740c6
loc_5740b6:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_8652a8]
fstp dword ptr [esp + 0Ch]
loc_5740c6:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 0Ch]
push edx
push eax
call near ptr _ZN5CFont8SetScaleEf
mov ecx, dword ptr ds:[unk_c17048]
add esp, 8
cmp ecx, edi
jne short loc_5740ea
fld dword ptr ds:[unk_8652a4]
jmp short loc_5740f6
loc_5740ea:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_8652a0]
loc_5740f6:
mov eax, dword ptr ds:[unk_c17044]
cmp eax, 0280h
jne short loc_57410a
fld dword ptr ds:[unk_86529c]
jmp short loc_574116
loc_57410a:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865298]
loc_574116:
cmp ecx, edi
jne short loc_574122
fld dword ptr ds:[unk_865038]
jmp short loc_57412e
loc_574122:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865294]
loc_57412e:
cmp eax, 0280h
jne short loc_57413d
fld dword ptr ds:[unk_86529c]
jmp short loc_574149
loc_57413d:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_865298]
loc_574149:
fstp dword ptr [esp + 010h]
push 0FFh
push 0
fstp dword ptr [esp + 024h]
push 0
fild dword ptr ds:[unk_c17044]
push 0
lea ecx, [esp + 01Ch]
fsub st(0), st(1)
fstp dword ptr [esp + 028h]
fstp st(0)
fild dword ptr ds:[unk_c17048]
fsub st(0), st(1)
fstp dword ptr [esp + 024h]
fstp st(0)
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push 1
push 0
push ecx
push 0
push 0
lea edx, [esp + 024h]
push edx
mov ecx, esi
call near ptr _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh
cmp dword ptr ds:[unk_c17048], edi
jne short loc_5741aa
mov dword ptr [esp + 0Ch], 043070000h
jmp short loc_5741ba
loc_5741aa:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865290]
fstp dword ptr [esp + 0Ch]
loc_5741ba:
cmp dword ptr ds:[unk_c17044], 0280h
jne short loc_5741d0
mov dword ptr [esp + 8], 043A00000h
jmp short loc_5741e0
loc_5741d0:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
loc_5741e0:
mov esi, dword ptr [esp + 024h]
push esi
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov ecx, dword ptr [esp + 8]
push eax
mov eax, dword ptr [esp + 010h]
push eax
push ecx
call near ptr _ZN5CFont14GetNumberLinesEffPt
movsx eax, ax
add esp, 0Ch
mov dword ptr [esp + 0Ch], eax
cmp eax, 1
mov eax, dword ptr ds:[unk_c17048]
jle short loc_574252
cmp eax, edi
jne short loc_574225
fld dword ptr ds:[unk_858a48]
fld dword ptr ds:[unk_85eed4]
jmp short loc_57423f
loc_574225:
fild dword ptr ds:[unk_c17048]
fst dword ptr [esp + 024h]
fmul dword ptr ds:[unk_86528c]
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_865288]
loc_57423f:
fild dword ptr [esp + 0Ch]
fmul st(0), st(1)
fsubr st(0), st(2)
call near ptr __ftol2
fstp st(0)
fstp st(0)
jmp short loc_57426f
loc_574252:
cmp eax, edi
jne short loc_57425e
fld dword ptr ds:[unk_858a20]
jmp short loc_57426a
loc_57425e:
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_865284]
loc_57426a:
call near ptr __ftol2
loc_57426f:
push esi
mov ecx, offset TheText
mov dword ptr [esp + 028h], eax
call near ptr _ZN5CText3GetEPKc
mov edi, eax
mov al, byte ptr ds:[unk_c1b362]
test al, al
jne short loc_5742df
push esi
push offset aNocd
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5742d1
push esi
push offset aOpencd
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5742d1
push esi
push offset aWrongcd
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_5742d1
push esi
push offset aCderror
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_5742df
loc_5742d1:
push edi
push offset unk_c1b36c
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 8
loc_5742df:
cmp dword ptr ds:[unk_c17044], 0280h
jne short loc_5742f5
mov dword ptr [esp + 0Ch], 043A00000h
jmp short loc_574305
loc_5742f5:
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
loc_574305:
fild dword ptr [esp + 024h]
mov edx, dword ptr [esp + 0Ch]
push edi
push ecx
fstp dword ptr [esp]
push edx
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop edi
pop esi
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
