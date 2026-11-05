.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__GetFadeStage:near
extern CCamera__GetFading:near
extern HudColour:byte
extern TheCamera:byte
extern ZoneToPrint:byte
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN11CTheScripts11bDisplayHudE:byte
extern _ZN11CTheScripts18bPlayerIsOffTheMapE:byte
extern _ZN17CEntryExitManager17ms_exitEnterStateE:byte
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN4CHud13m_ZoneToPrintE:byte
extern _ZN4CHud14m_VehicleStateE:byte
extern _ZN4CHud15m_ZoneFadeTimerE:byte
extern _ZN4CHud15m_ZoneNameTimerE:byte
extern _ZN4CHud15m_pLastZoneNameE:byte
extern _ZN4CHud9m_MessageE:byte
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont21PrintStringFromBottomEffPt:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetSlantEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN9CGangWars15bGangWarsActiveE:byte
extern _ZN9CPopCycle15m_pCurrZoneInfoE:byte
extern __ftol2:near
extern fZero:byte
extern sniperZoomValue:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858cdc:byte
extern unk_858f08:byte
extern unk_85950c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859948:byte
extern unk_859a94:byte
extern unk_85a994:byte
extern unk_866b70:byte
extern unk_866b74:byte
extern unk_866c0c:byte
extern unk_baa3e0:byte
extern unk_baa3e4:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud12DrawAreaNameEv
public loc_58aa84
public loc_58aa98
public loc_58aaa8
public loc_58aad3
public loc_58aadb
public loc_58aae5
public loc_58aaeb
public loc_58aaf3
public loc_58ab13
public loc_58ab4d
public loc_58ab75
public loc_58ab95
public loc_58abcf
public loc_58abee
public loc_58ac14
public loc_58ac62
public loc_58ac7a
public loc_58aca0
public loc_58acac
public loc_58adee
public loc_58ae02
public loc_58ae71
public loc_58ae77
public loc_58ae79
public loc_58ae7c
public loc_58ae90
.text segment byte public use32 'CODE'
_ZN4CHud12DrawAreaNameEv:
push ecx
mov edx, dword ptr ds:[ZoneToPrint]
push edi
xor edi, edi
cmp edx, edi
db 0Fh,084h,017h,04h,00h,00h ; je 0x58ae79
mov eax, dword ptr ds:[_ZN4CHud11m_ZoneStateE]
push ebp
push esi
mov esi, dword ptr ds:[_ZN4CHud15m_pLastZoneNameE]
cmp edx, esi
mov ebp, 3
db 074h,07Bh ; je 0x58aaf3
cmp eax, 4
db 077h,06Eh ; ja 0x58aaeb
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x58ae7c]
dd offset loc_58ae7c
loc_58aa84:
mov cl, byte ptr ds:[_ZN11CTheScripts18bPlayerIsOffTheMapE]
test cl, cl
jne short loc_58aa98
mov cl, byte ptr ds:[_ZN11CTheScripts11bDisplayHudE]
test cl, cl
jne short loc_58aaa8
loc_58aa98:
mov ecx, dword ptr ds:[_ZN17CEntryExitManager17ms_exitEnterStateE]
cmp ecx, 1
je short loc_58aaa8
cmp ecx, 2
jne short loc_58aaeb
loc_58aaa8:
mov ecx, dword ptr ds:[_ZN4CHud14m_VehicleStateE]
cmp ecx, 1
mov eax, 2
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], eax
mov dword ptr ds:[_ZN4CHud15m_ZoneNameTimerE], edi
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], edi
mov dword ptr ds:[_ZN4CHud13m_ZoneToPrintE], edx
je short loc_58aad3
cmp ecx, eax
jne short loc_58aaeb
loc_58aad3:
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], ebp
jmp short loc_58aaeb
loc_58aadb:
mov eax, 4
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], eax
loc_58aae5:
mov dword ptr ds:[_ZN4CHud15m_ZoneNameTimerE], edi
loc_58aaeb:
mov esi, edx
mov dword ptr ds:[_ZN4CHud15m_pLastZoneNameE], esi
loc_58aaf3:
cmp eax, edi
mov dword ptr [esp + 0Ch], 0437F0000h
db 0Fh,084h,074h,03h,00h,00h ; je 0x58ae77
dec eax
cmp eax, ebp
db 0Fh,087h,0A0h,01h,00h,00h ; ja 0x58acac
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x58ae90]
dd offset loc_58ae90
loc_58ab13:
mov ecx, offset TheCamera
call near ptr CCamera__GetFading
test al, al
jne short loc_58ab4d
mov ecx, offset TheCamera
call near ptr CCamera__GetFadeStage
cmp eax, 2
je short loc_58ab4d
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], eax
loc_58ab4d:
fild dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE]
mov esi, 03E8h
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58ab75
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], esi
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], 1
loc_58ab75:
mov ecx, offset TheCamera
call near ptr CCamera__GetFadeStage
cmp eax, 2
jne near ptr loc_58ac62
mov dword ptr [esp + 0Ch], 0437F0000h
jmp near ptr loc_58aca0
loc_58ab95:
mov ecx, offset TheCamera
call near ptr CCamera__GetFading
test al, al
jne short loc_58abcf
mov ecx, offset TheCamera
call near ptr CCamera__GetFadeStage
cmp eax, 2
je short loc_58abcf
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], eax
loc_58abcf:
fild dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58abee
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], edi
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], edi
loc_58abee:
mov ecx, offset TheCamera
call near ptr CCamera__GetFadeStage
cmp eax, 2
jne short loc_58ac62
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], 03E8h
mov dword ptr [esp + 0Ch], 0437F0000h
jmp near ptr loc_58acac
loc_58ac14:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE]
add ecx, eax
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], ecx
fild dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58ac62
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], edi
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], 2
mov dword ptr ds:[_ZN4CHud13m_ZoneToPrintE], esi
loc_58ac62:
fild dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 0Ch]
jmp short loc_58acac
loc_58ac7a:
fild dword ptr ds:[_ZN4CHud15m_ZoneNameTimerE]
mov esi, 03E8h
mov dword ptr [esp + 0Ch], 0437F0000h
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], esi
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 041h
jne short loc_58acac
loc_58aca0:
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], ebp
mov dword ptr ds:[_ZN4CHud15m_ZoneFadeTimerE], esi
loc_58acac:
mov al, byte ptr ds:[_ZN4CHud9m_MessageE]
test al, al
jne near ptr loc_58ae71
fld dword ptr ds:[unk_baa3e0]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_58ae71
fld dword ptr ds:[unk_baa3e4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_58ae71
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ebx
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN4CHud15m_ZoneNameTimerE]
add ecx, eax
push 1
mov dword ptr ds:[_ZN4CHud15m_ZoneNameTimerE], ecx
call near ptr _ZN5CFont15SetProportionalEh
push edi
push edi
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
add esp, 4
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c0c]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
push 2
call near ptr _ZN5CFont7SetEdgeEa
push 2
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17044]
add esp, 0Ch
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85a994]
fstp dword ptr [esp]
call near ptr _ZN5CFont19SetRightJustifyWrapEf
fld dword ptr [esp + 014h]
add esp, 4
call near ptr __ftol2
xor ebx, ebx
mov bl, al
lea ecx, [esp + 010h]
push ebx
push edi
push edi
push edi
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push edi
call near ptr _ZN5CFont12SetFontStyleEh
mov al, byte ptr ds:[_ZN9CGangWars15bGangWarsActiveE]
add esp, 8
test al, al
je short loc_58adee
mov eax, dword ptr ds:[_ZN9CPopCycle15m_pCurrZoneInfoE]
cmp eax, edi
je short loc_58adee
mov cl, byte ptr [eax + 0Bh]
test cl, cl
je short loc_58adee
mov cl, byte ptr [eax + 0Ch]
test cl, cl
je short loc_58adee
mov cl, byte ptr [eax + 0Dh]
test cl, cl
je short loc_58adee
xor ecx, ecx
mov cl, byte ptr [eax + 0Dh]
xor edx, edx
mov dl, byte ptr [eax + 0Ch]
movzx eax, byte ptr [eax + 0Bh]
push ebx
push ecx
lea ecx, [esp + 018h]
push edx
push eax
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
jmp short loc_58ae02
loc_58adee:
push ebx
push ebp
lea edx, [esp + 018h]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
mov eax, dword ptr [eax]
push eax
loc_58ae02:
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
mov ecx, dword ptr ds:[_ZN4CHud13m_ZoneToPrintE]
add esp, 4
fmul st(0), st(1)
push ecx
fild dword ptr ds:[unk_c17044]
sub esp, 8
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_866b70]
fmul st(0), st(1)
fsubr st(0), st(2)
fxch st(1)
fmul dword ptr ds:[unk_866b74]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fstp st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85950c]
fsubr dword ptr [esp + 01Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont21PrintStringFromBottomEffPt
push edi
call near ptr _ZN5CFont8SetSlantEf
add esp, 010h
pop ebx
pop esi
pop ebp
pop edi
pop ecx
ret
loc_58ae71:
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], ebp
loc_58ae77:
pop esi
pop ebp
loc_58ae79:
pop edi
pop ecx
ret
loc_58ae7c:
dd offset loc_58aa84
dd offset loc_58aadb
dd offset loc_58aadb
dd offset loc_58aadb
dd offset loc_58aae5
loc_58ae90:
dd offset loc_58ac7a
dd offset loc_58ab13
dd offset loc_58ab95
dd offset loc_58ac14
.text ends
end
