.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _?StyledText_3:byte
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN11CTheScripts12MessageWidthE:byte
extern _ZN11CTheScripts13MessageCentreE:byte
extern _ZN11CTheScripts21bUseMessageFormattingE:byte
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN4CHud14m_VehicleStateE:byte
extern _ZN4CHud18bDrawingVitalStatsE:byte
extern _ZN4CHud9m_MessageE:byte
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont18SetBackgroundColorE5CRGBA:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern g_blendDist_:byte
extern unk_858a10:byte
extern unk_858a14:byte
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_858c98:byte
extern unk_858f08:byte
extern unk_859000:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_865374:byte
extern unk_866c1c:byte
extern unk_866c20:byte
extern unk_866c24:byte
extern unk_b6f065:byte
extern unk_ba678c:byte
extern unk_bab214:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud13DrawSubtitlesEv
public loc_58c276
public loc_58c28a
public loc_58c299
public loc_58c358
public loc_58c3e7
public loc_58c3f7
public loc_58c4b0
public loc_58c5cb
public loc_58c687
public loc_58c692
public loc_58c69c
.text segment byte public use32 'CODE'
_ZN4CHud13DrawSubtitlesEv:
mov al, byte ptr ds:[_ZN4CHud9m_MessageE]
sub esp, 010h
test al, al
je near ptr loc_58c69c
mov al, byte ptr ds:[_?StyledText_3]
test al, al
je short loc_58c276
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
je near ptr loc_58c69c
loc_58c276:
mov ecx, dword ptr ds:[_ZN4CHud14m_VehicleStateE]
test ecx, ecx
mov eax, 3
je short loc_58c28a
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], eax
loc_58c28a:
mov ecx, dword ptr ds:[_ZN4CHud11m_ZoneStateE]
test ecx, ecx
je short loc_58c299
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], eax
loc_58c299:
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
add esp, 8
push 080h
push 0
push 0
push 0
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont18SetBackgroundColorE5CRGBA
push 0
call near ptr _ZN5CFont14SetOrientationEh
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
call near ptr _ZN5CFont21SetDropShadowPositionEa
push 1
call near ptr _ZN5CFont12SetFontStyleEh
add esp, 014h
push 0FFh
push 0E1h
push 0E1h
push 0E1h
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 2
call near ptr _ZN5CFont21SetDropShadowPositionEa
add esp, 8
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
mov al, byte ptr ds:[unk_b6f065]
add esp, 4
test al, al
je near ptr loc_58c3e7
mov al, byte ptr ds:[unk_ba678c]
test al, al
mov byte ptr ds:[unk_bab214], 1
jne short loc_58c358
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne near ptr loc_58c692
loc_58c358:
fild dword ptr ds:[unk_c17044]
push ecx
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
fmul dword ptr ds:[unk_858b34]
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont13SetCentreSizeEf
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [esp]
push ecx
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866c24]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859524]
add esp, 8
cdq
fmul st(0), st(1)
push offset _ZN4CHud9m_MessageE
sub esp, 8
fmul dword ptr ds:[unk_858a14]
sub eax, edx
sar eax, 1
mov dword ptr [esp + 018h], eax
fsubr st(0), st(1)
fstp dword ptr [esp + 4]
fstp st(0)
fild dword ptr [esp + 018h]
jmp near ptr loc_58c687
loc_58c3e7:
mov al, byte ptr ds:[unk_bab214]
test al, al
je short loc_58c3f7
mov byte ptr ds:[_ZN4CHud9m_MessageE], 0
loc_58c3f7:
fild dword ptr ds:[unk_c17048]
sub esp, 8
mov byte ptr ds:[unk_bab214], 0
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c20]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866c24]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
mov al, byte ptr ds:[_ZN11CTheScripts21bUseMessageFormattingE]
add esp, 8
test al, al
je short loc_58c4b0
fild dword ptr ds:[unk_c17044]
movzx eax, word ptr ds:[_ZN11CTheScripts12MessageWidthE]
mov dword ptr [esp + 0Ch], eax
push ecx
fmul dword ptr ds:[unk_859520]
fimul dword ptr [esp + 010h]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
fild dword ptr ds:[unk_c17048]
movzx ecx, word ptr ds:[_ZN11CTheScripts13MessageCentreE]
fld dword ptr ds:[unk_859524]
add esp, 4
push offset _ZN4CHud9m_MessageE
fmul st(0), st(1)
sub esp, 8
fld dword ptr ds:[unk_866c1c]
mov dword ptr [esp + 018h], ecx
fmul st(0), st(1)
fsubr st(0), st(2)
fxch st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fstp dword ptr [esp + 4]
fstp st(0)
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fimul dword ptr [esp + 018h]
jmp near ptr loc_58c687
loc_58c4b0:
mov al, byte ptr ds:[_ZN4CHud18bDrawingVitalStatsE]
test al, al
je near ptr loc_58c5cb
fild dword ptr ds:[unk_c17048]
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c20]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866c24]
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
fild dword ptr ds:[unk_c17044]
add esp, 4
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
fld dword ptr ds:[unk_859000]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[g_blendDist_]
fsubr st(0), st(3)
fsub st(0), st(1)
fxch st(2)
fmul dword ptr ds:[unk_865374]
fadd st(0), st(1)
fsubp st(2), st(0)
fxch st(1)
fmul dword ptr ds:[unk_858c98]
fstp dword ptr [esp]
fstp st(0)
fstp st(0)
call near ptr _ZN5CFont13SetCentreSizeEf
fild dword ptr ds:[unk_c17048]
add esp, 4
fld dword ptr ds:[unk_859524]
push offset _ZN4CHud9m_MessageE
sub esp, 8
fmul st(0), st(1)
fild dword ptr ds:[unk_c17044]
fst dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859520]
fst dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859000]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_865374]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_866c1c]
fmul st(0), st(1)
fsubr st(0), st(2)
fxch st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fstp dword ptr [esp + 4]
fstp st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[g_blendDist_]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 014h]
fsub dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 018h]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858a10]
faddp st(1), st(0)
jmp near ptr loc_58c687
loc_58c5cb:
fild dword ptr ds:[unk_c17044]
push ecx
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
fld dword ptr ds:[unk_859000]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[g_blendDist_]
fsubr st(0), st(3)
fsub st(0), st(1)
fxch st(2)
fmul dword ptr ds:[unk_865374]
fadd st(0), st(1)
fsubp st(2), st(0)
fxch st(1)
fstp dword ptr [esp]
fstp st(0)
fstp st(0)
call near ptr _ZN5CFont13SetCentreSizeEf
fild dword ptr ds:[unk_c17048]
add esp, 4
fld dword ptr ds:[unk_859524]
push offset _ZN4CHud9m_MessageE
sub esp, 8
fmul st(0), st(1)
fild dword ptr ds:[unk_c17044]
fst dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859520]
fst dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_859000]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_865374]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_866c1c]
fmul st(0), st(1)
fsubr st(0), st(2)
fxch st(1)
db 0DCh,0C0h ; fadd st(0), st(0)
fsubp st(1), st(0)
fstp dword ptr [esp + 4]
fstp st(0)
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[g_blendDist_]
fsubr dword ptr [esp + 010h]
fsub dword ptr [esp + 014h]
fsub dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esp + 018h]
loc_58c687:
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_58c692:
push 0
call near ptr _ZN5CFont21SetDropShadowPositionEa
add esp, 4
loc_58c69c:
add esp, 010h
ret
.text ends
end
