.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN11CTheScripts11bDisplayHudE:byte
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN4CHud14m_VehicleStateE:byte
extern _ZN4CHud14m_pVehicleNameE:byte
extern _ZN4CHud18m_VehicleFadeTimerE:byte
extern _ZN4CHud18m_VehicleNameTimerE:byte
extern _ZN4CHud18m_pLastVehicleNameE:byte
extern _ZN4CHud21m_pVehicleNameToPrintE:byte
extern _ZN4CHud9m_MessageE:byte
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetSlantEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern sniperZoomValue:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858cdc:byte
extern unk_858ce8:byte
extern unk_85950c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859948:byte
extern unk_859a94:byte
extern unk_866b70:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud15DrawVehicleNameEv
public loc_58aec9
public loc_58aefc
public loc_58af27
public loc_58af2d
public loc_58af35
public loc_58af4d
public loc_58af9b
public loc_58afc2
public loc_58aff7
public loc_58affd
public loc_58b015
public loc_58b038
public loc_58b040
public loc_58b15e
public loc_58b167
public loc_58b16c
.text segment byte public use32 'CODE'
_ZN4CHud15DrawVehicleNameEv:
push ecx
mov edx, dword ptr ds:[_ZN4CHud14m_pVehicleNameE]
push edi
xor edi, edi
cmp edx, edi
jne short loc_58aec9
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], edi
mov dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE], edi
mov dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], edi
mov dword ptr ds:[_ZN4CHud18m_pLastVehicleNameE], edi
pop edi
pop ecx
ret
loc_58aec9:
mov eax, dword ptr ds:[_ZN4CHud14m_VehicleStateE]
push ebx
push esi
mov esi, dword ptr ds:[_ZN4CHud18m_pLastVehicleNameE]
cmp edx, esi
mov ebx, 3
je short loc_58af35
cmp eax, edi
je short loc_58aefc
jle short loc_58af2d
cmp eax, 4
jg short loc_58af2d
mov eax, 4
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], eax
mov dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE], edi
jmp short loc_58af2d
loc_58aefc:
mov ecx, dword ptr ds:[_ZN4CHud11m_ZoneStateE]
cmp ecx, 1
mov eax, 2
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], eax
mov dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE], edi
mov dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], edi
mov dword ptr ds:[_ZN4CHud21m_pVehicleNameToPrintE], edx
je short loc_58af27
cmp ecx, eax
jne short loc_58af2d
loc_58af27:
mov dword ptr ds:[_ZN4CHud11m_ZoneStateE], ebx
loc_58af2d:
mov esi, edx
mov dword ptr ds:[_ZN4CHud18m_pLastVehicleNameE], esi
loc_58af35:
cmp eax, edi
db 0Fh,084h,02Ah,02h,00h,00h ; je 0x58b167
dec eax
cmp eax, ebx
db 0Fh,087h,0FAh,00h,00h,00h ; ja 0x58b040
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x58b16c]
dd offset loc_58b16c
loc_58af4d:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE]
add ecx, eax
mov dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], ecx
fild dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58affd
mov dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], 03E8h
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], 1
jmp short loc_58affd
loc_58af9b:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], eax
jns short loc_58affd
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], edi
jmp short loc_58aff7
loc_58afc2:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], eax
jns short loc_58affd
mov dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE], edi
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], 2
mov dword ptr ds:[_ZN4CHud21m_pVehicleNameToPrintE], esi
loc_58aff7:
mov dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], edi
loc_58affd:
fild dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
fstp dword ptr [esp + 0Ch]
jmp short loc_58b040
loc_58b015:
fild dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE]
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 041h
jne short loc_58b038
mov dword ptr ds:[_ZN4CHud14m_VehicleStateE], ebx
mov dword ptr ds:[_ZN4CHud18m_VehicleFadeTimerE], 03E8h
loc_58b038:
mov dword ptr [esp + 0Ch], 0437F0000h
loc_58b040:
mov al, byte ptr ds:[_ZN4CHud9m_MessageE]
test al, al
jne near ptr loc_58b167
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE]
add ecx, eax
push 1
mov dword ptr ds:[_ZN4CHud18m_VehicleNameTimerE], ecx
call near ptr _ZN5CFont15SetProportionalEh
push edi
push edi
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
add esp, 4
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858ce8]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
push 2
call near ptr _ZN5CFont14SetOrientationEh
push edi
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 2
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont7SetEdgeEa
fld dword ptr [esp + 024h]
add esp, 018h
call near ptr __ftol2
xor ebx, ebx
mov bl, al
lea eax, [esp + 0Ch]
mov ecx, offset HudColour
push ebx
push 1
push eax
call near ptr _ZN11CHudColours6GetRGBEhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push ebx
push edi
push edi
push edi
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
mov al, byte ptr ds:[_ZN11CTheScripts11bDisplayHudE]
add esp, 4
test al, al
je short loc_58b15e
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[_ZN4CHud21m_pVehicleNameToPrintE]
fild dword ptr ds:[unk_c17044]
push eax
sub esp, 8
fld st(1)
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866b70]
fsubr st(0), st(2)
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_859520]
fmul st(0), st(1)
fmul dword ptr ds:[unk_85950c]
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_58b15e:
push edi
call near ptr _ZN5CFont8SetSlantEf
add esp, 4
loc_58b167:
pop esi
pop ebx
pop edi
pop ecx
ret
loc_58b16c:
dd offset loc_58b015
dd offset loc_58af4d
dd offset loc_58af9b
dd offset loc_58afc2
nop
nop
nop
nop
.text ends
end
