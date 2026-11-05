.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerSpeedi:near
extern _Z17FindPlayerVehicleib:near
extern _Z29FindPlayerCentreOfWorldForMapi:near
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CGameLogic18n2PlayerPedInFocusE:byte
extern _ZN11CPlayerInfo20IsPlayerInRemoteModeEv:near
extern _ZN11CTheScripts14RadarZoomValueE:byte
extern _ZN5CGame8currAreaE:byte
extern _ZN6CRadar12DrawRadarMapEv:near
extern _ZN6CRadar12m_radarRangeE:byte
extern _ZN6CRadar16vec2DRadarOriginE:byte
extern _ZN6CRadar21CalculateCachedSinCosEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_858c20:byte
extern unk_858c24:byte
extern unk_85a994:byte
extern unk_85f074:byte
extern unk_866b88:byte
extern unk_866b8c:byte
extern unk_ba676c:byte
extern unk_baa24c:byte
public _ZN6CRadar7DrawMapEv
public loc_586b9b
public loc_586b9e
public loc_586bc7
public loc_586bf9
public loc_586c08
public loc_586c72
public loc_586c95
public loc_586c9f
public loc_586cb1
public loc_586cfd
public loc_586d06
public loc_586d0d
public loc_586d1a
public loc_586d53
.text segment byte public use32 'CODE'
_ZN6CRadar7DrawMapEv:
sub esp, 034h
call near ptr _ZN6CRadar21CalculateCachedSinCosEv
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_586c72
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
add ecx, offset _ZN6CWorld7PlayersE
call near ptr _ZN11CPlayerInfo20IsPlayerInRemoteModeEv
test al, al
jne near ptr loc_586c72
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_586c08
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 0594h]
add esp, 8
cmp ecx, 4
jne near ptr loc_586c08
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp word ptr [eax + 022h], 021Bh
je near ptr loc_586c08
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
mov ecx, dword ptr [eax + 014h]
add esp, 8
test ecx, ecx
je short loc_586b9b
lea eax, [ecx + 030h]
jmp short loc_586b9e
loc_586b9b:
add eax, 4
loc_586b9e:
fld dword ptr [eax + 8]
fmul dword ptr ds:[unk_858b4c]
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jp short loc_586bc7
mov dword ptr ds:[_ZN6CRadar12m_radarRangeE], 043AA0000h
jmp near ptr loc_586c9f
loc_586bc7:
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 5
jp short loc_586bf9
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr ds:[unk_858c24]
fmul dword ptr ds:[unk_866b8c]
fadd dword ptr ds:[unk_85f074]
fstp dword ptr ds:[_ZN6CRadar12m_radarRangeE]
jmp near ptr loc_586c9f
loc_586bf9:
mov dword ptr ds:[_ZN6CRadar12m_radarRangeE], 043AF0000h
jmp near ptr loc_586c9f
loc_586c08:
push -1
call near ptr _Z15FindPlayerSpeedi
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
add esp, 4
fld dword ptr [eax]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
db 0D9h,054h,024h,00h ; fst dword ptr [esp]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jnp short loc_586c95
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 5
jp short loc_586bf9
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fsub dword ptr ds:[unk_858c24]
fmul dword ptr ds:[unk_866b88]
fadd dword ptr ds:[unk_85a994]
fstp dword ptr ds:[_ZN6CRadar12m_radarRangeE]
jmp short loc_586c9f
loc_586c72:
mov al, byte ptr ds:[_ZN11CTheScripts14RadarZoomValueE]
test al, al
je short loc_586c95
movzx eax, al
mov ecx, 0B4h
sub ecx, eax
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fstp dword ptr ds:[_ZN6CRadar12m_radarRangeE]
jmp short loc_586c9f
loc_586c95:
mov dword ptr ds:[_ZN6CRadar12m_radarRangeE], 043340000h
loc_586c9f:
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
test al, al
jne short loc_586cb1
push 0
lea edx, [esp + 8]
push edx
jmp short loc_586d0d
loc_586cb1:
mov eax, dword ptr ds:[_ZN10CGameLogic18n2PlayerPedInFocusE]
sub eax, 0
je short loc_586d06
dec eax
je short loc_586cfd
push esi
lea eax, [esp + 8]
push 1
push eax
call near ptr _Z29FindPlayerCentreOfWorldForMapi
lea ecx, [esp + 01Ch]
push 0
push ecx
mov esi, eax
call near ptr _Z29FindPlayerCentreOfWorldForMapi
fld dword ptr [eax]
fadd dword ptr [esi]
add esp, 010h
fld dword ptr [eax + 4]
fadd dword ptr [esi + 4]
pop esi
fstp dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
jmp short loc_586d1a
loc_586cfd:
push 1
lea edx, [esp + 020h]
push edx
jmp short loc_586d0d
loc_586d06:
push 0
lea eax, [esp + 02Ch]
push eax
loc_586d0d:
call near ptr _Z29FindPlayerCentreOfWorldForMapi
fld dword ptr [eax]
fld dword ptr [eax + 4]
add esp, 8
loc_586d1a:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
fxch st(1)
test eax, eax
fstp dword ptr ds:[_ZN6CRadar16vec2DRadarOriginE]
fstp dword ptr ds:[unk_baa24c]
jne short loc_586d53
push -1
call near ptr _Z13FindPlayerPedi
mov cl, byte ptr [eax + 02Fh]
add esp, 4
test cl, cl
jne short loc_586d53
cmp dword ptr ds:[unk_ba676c], 1
je short loc_586d53
add esp, 034h
jmp near ptr _ZN6CRadar12DrawRadarMapEv
loc_586d53:
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
