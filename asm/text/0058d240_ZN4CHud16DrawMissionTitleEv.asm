.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _?StyledText_2:byte
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN4CHud14SetHelpMessageEPcbbb:near
extern _ZN4CHud15m_ZoneFadeTimerE:byte
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont21PrintStringFromBottomEffPt:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern fZero:byte
extern g_blendDist_:byte
extern styledText2Alpha:byte
extern unk_858b38:byte
extern unk_858bb0:byte
extern unk_858c24:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859918:byte
extern unk_863194:byte
extern unk_baa3c4:byte
extern unk_baa3e0:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud16DrawMissionTitleEv
public loc_58d29b
public loc_58d332
public loc_58d353
public loc_58d39f
public loc_58d3ab
public loc_58d3d9
public loc_58d481
.text segment byte public use32 'CODE'
_ZN4CHud16DrawMissionTitleEv:
push ecx
mov al, byte ptr ds:[_?StyledText_2]
test al, al
je near ptr loc_58d481
fld dword ptr ds:[unk_baa3e0]
push 0
fcomp dword ptr ds:[fZero]
push 0
fnstsw ax
test ah, 044h
jp short loc_58d29b
push 1
push 0
mov dword ptr ds:[unk_baa3c4], 0C2700000h
mov dword ptr ds:[unk_baa3e0], 03F800000h
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], 0
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], 0
call near ptr _ZN4CHud14SetHelpMessageEPcbbb
add esp, 010h
pop ecx
ret
loc_58d29b:
call near ptr _ZN5CFont13SetBackgroundEhh
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 2
call near ptr _ZN5CFont14SetOrientationEh
push 3
call near ptr _ZN5CFont12SetFontStyleEh
fild dword ptr ds:[unk_c17048]
add esp, 010h
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859918]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
mov eax, dword ptr ds:[unk_c17044]
add eax, -014h
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
add esp, 8
fcomp dword ptr ds:[unk_baa3c4]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_58d353
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_58d332
fadd dword ptr ds:[unk_858c54]
loc_58d332:
fmul dword ptr ds:[unk_858c24]
mov dword ptr ds:[styledText2Alpha], 0437F0000h
fadd dword ptr ds:[unk_baa3c4]
fstp dword ptr ds:[unk_baa3c4]
jmp near ptr loc_58d3d9
loc_58d353:
fadd dword ptr ds:[unk_baa3e0]
fst dword ptr ds:[unk_baa3e0]
fcomp dword ptr ds:[unk_858bb0]
fnstsw ax
test ah, 1
jne short loc_58d3ab
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr ds:[unk_baa3e0], 042F00000h
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_58d39f
fadd dword ptr ds:[unk_858c54]
loc_58d39f:
fsubr dword ptr ds:[styledText2Alpha]
fstp dword ptr ds:[styledText2Alpha]
loc_58d3ab:
fld dword ptr ds:[styledText2Alpha]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_58d3d9
mov dword ptr ds:[styledText2Alpha], 0
mov byte ptr ds:[_?StyledText_2], 0
mov dword ptr ds:[unk_baa3e0], 0
loc_58d3d9:
push 2
call near ptr _ZN5CFont7SetEdgeEa
fld dword ptr ds:[styledText2Alpha]
add esp, 4
call near ptr __ftol2
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push eax
push 0
push 0
push 0
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
fld dword ptr ds:[styledText2Alpha]
add esp, 4
call near ptr __ftol2
db 08Dh,054h,024h,00h ; lea edx, [esp]
mov ecx, offset HudColour
push eax
push 6
push edx
call near ptr _ZN11CHudColours6GetRGBEhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
fild dword ptr ds:[unk_c17044]
add esp, 4
push offset _?StyledText_2
fld st(1)
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_863194]
fsubr st(0), st(2)
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
fmul dword ptr ds:[g_blendDist_]
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
fstp st(0)
call near ptr _ZN5CFont21PrintStringFromBottomEffPt
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 010h
pop ecx
ret
loc_58d481:
mov dword ptr ds:[unk_baa3e0], 0
pop ecx
ret
db 090h,090h,090h
.text ends
end
