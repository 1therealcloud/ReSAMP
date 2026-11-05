.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _?StyledText_3:byte
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN4CHud12m_BigMessageE:byte
extern _ZN4CHud14m_VehicleStateE:byte
extern _ZN5CFont10SetJustifyEh:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont21PrintStringFromBottomEffPt:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern _styledText3Alpha:byte
extern fZero:byte
extern sniperZoomValue:byte
extern styledText3PosY:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858ca4:byte
extern unk_858ee8:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859974:byte
extern unk_baa3e4:byte
extern unk_bab224:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud23DrawBustedWastedMessageEv
public loc_58ca9d
public loc_58cadb
public loc_58caee
public loc_58cb22
public loc_58cb4a
public loc_58cb73
public loc_58cb9c
public loc_58cc74
.text segment byte public use32 'CODE'
_ZN4CHud23DrawBustedWastedMessageEv:
push ecx
mov al, byte ptr ds:[_?StyledText_3]
test al, al
je near ptr loc_58cc74
test byte ptr ds:[unk_bab224], 1
mov ecx, dword ptr ds:[unk_c17048]
jne short loc_58ca9d
or dword ptr ds:[unk_bab224], 1
mov eax, ecx
cdq
sub eax, edx
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858ca4]
fsubp st(1), st(0)
fstp dword ptr ds:[styledText3PosY]
loc_58ca9d:
fld dword ptr ds:[unk_baa3e4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_58cb4a
mov eax, dword ptr ds:[_ZN4CHud14m_VehicleStateE]
test eax, eax
mov dword ptr ds:[unk_baa3e4], 03F800000h
mov dword ptr ds:[_styledText3Alpha], 0
je short loc_58cadb
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], 0
loc_58cadb:
mov eax, dword ptr ds:[_ZN4CHud11m_ZoneStateE]
test eax, eax
je short loc_58caee
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], 0
loc_58caee:
mov al, byte ptr ds:[_ZN4CHud12m_BigMessageE]
test al, al
mov eax, ecx
cdq
je short loc_58cb22
sub eax, edx
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858ca4]
fsubp st(1), st(0)
fstp dword ptr ds:[styledText3PosY]
pop ecx
ret
loc_58cb22:
sub eax, edx
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858ca4]
fsubp st(1), st(0)
fstp dword ptr ds:[styledText3PosY]
pop ecx
ret
loc_58cb4a:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_58cb73
fadd dword ptr ds:[unk_858c54]
loc_58cb73:
fmul dword ptr ds:[unk_858ee8]
fadd dword ptr ds:[_styledText3Alpha]
fst dword ptr ds:[_styledText3Alpha]
fcomp dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_58cb9c
mov dword ptr ds:[_styledText3Alpha], 0437F0000h
loc_58cb9c:
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859974]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_859974]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
call near ptr _ZN5CFont10SetJustifyEh
push 0
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont12SetFontStyleEh
push 3
call near ptr _ZN5CFont7SetEdgeEa
fld dword ptr ds:[_styledText3Alpha]
add esp, 01Ch
call near ptr __ftol2
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push eax
push 0
push 0
push 0
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
fld dword ptr ds:[_styledText3Alpha]
add esp, 4
call near ptr __ftol2
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push eax
push 4
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
mov eax, dword ptr ds:[styledText3PosY]
add esp, 4
push offset _?StyledText_3
push eax
mov eax, dword ptr ds:[unk_c17044]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont21PrintStringFromBottomEffPt
add esp, 0Ch
pop ecx
ret
loc_58cc74:
mov dword ptr ds:[unk_baa3e4], 0
pop ecx
ret
.text ends
end
