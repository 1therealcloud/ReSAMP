.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _Z29FindPlayerCentreOfWorldForMapi:near
extern _ZN10CEntryExit33GetPositionRelativeToOutsideWorldER7CVector:near
extern _ZN11CHudColours12GetIntColourEh:near
extern _ZN11CTheScripts14RadarZoomValueE:byte
extern _ZN11CTheScripts18IsPlayerOnAMissionEv:near
extern _ZN11CTheScripts7DbgFlagE:byte
extern _ZN6CRadar13ms_RadarTraceE:byte
extern _ZN6CRadar15DrawRadarSpriteEtffh:near
extern _ZN6CRadar15LimitRadarPointER9CVector2D:near
extern _ZN6CRadar15ShowRadarMarkerE7CVectorjf:near
extern _ZN6CRadar18CalculateBlipAlphaEf:near
extern _ZN6CRadar19AddBlipToLegendListEhi:near
extern _ZN6CRadar19GetRadarTraceColourEjh:near
extern _ZN6CRadar23HasThisBlipBeenRevealedEi:near
extern _ZN6CRadar24ShowRadarTraceWithHeightEffjhhhhh:near
extern _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_:near
extern _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_:near
extern fOne:byte
extern unk_858b1c:byte
extern unk_858b90:byte
extern unk_858ca0:byte
extern unk_ba678f:byte
extern unk_ba67a1:byte
extern unk_ba8716:byte
public _ZN6CRadar13DrawCoordBlipEihif
public loc_586d8e
public loc_586db1
public loc_586dbf
public loc_586dc1
public loc_586dc6
public loc_586dd5
public loc_586e23
public loc_586e4b
public loc_586e73
public loc_586ec2
public loc_586ece
public loc_586f16
public loc_586f4b
public loc_586f86
public loc_586fa5
public loc_586fb7
public loc_586ff0
.text segment byte public use32 'CODE'
_ZN6CRadar13DrawCoordBlipEihif:
sub esp, 024h
push ebx
push esi
push edi
mov edi, dword ptr [esp + 034h]
lea esi, [edi + edi*4]
mov al, byte ptr [esi*8 + unk_ba8716]
lea esi, [esi*8 + _ZN6CRadar13ms_RadarTraceE]
and al, 03Ch
cmp al, 014h
jne short loc_586d8e
call near ptr _ZN11CTheScripts18IsPlayerOnAMissionEv
test al, al
jne near ptr loc_586ff0
loc_586d8e:
xor eax, eax
mov al, byte ptr [esi + 025h]
mov cl, al
shr cl, 6
test cl, cl
jne short loc_586db1
mov ecx, dword ptr [esi]
push 0
and eax, 0FFFFFF01h
push eax
push ecx
call near ptr _ZN6CRadar19GetRadarTraceColourEjh
add esp, 0Ch
jmp short loc_586dc6
loc_586db1:
cmp cl, 1
mov ecx, offset HudColour
jne short loc_586dbf
push 0Dh
jmp short loc_586dc1
loc_586dbf:
push 0
loc_586dc1:
call near ptr _ZN11CHudColours12GetIntColourEh
loc_586dc6:
mov ebx, eax
mov al, byte ptr [esi + 026h]
and al, 3
cmp al, 3
je short loc_586dd5
cmp al, 1
jne short loc_586e23
loc_586dd5:
mov al, byte ptr ds:[_ZN11CTheScripts7DbgFlagE]
test al, al
je short loc_586e23
mov edx, dword ptr [esi + 018h]
push edx
push ebx
lea eax, [esi + 8]
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN6CRadar15ShowRadarMarkerE7CVectorjf
fld dword ptr [esi + 018h]
fsub dword ptr ds:[unk_858b1c]
add esp, 014h
fst dword ptr [esi + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_586e23
mov dword ptr [esi + 018h], 040A00000h
loc_586e23:
mov dl, byte ptr [esi + 024h]
xor ecx, ecx
test dl, dl
movzx edx, byte ptr [esp + 038h]
sete cl
cmp edx, ecx
je near ptr loc_586ff0
mov al, byte ptr [esi + 026h]
and al, 3
cmp al, 3
je short loc_586e4b
cmp al, 2
jne near ptr loc_586ff0
loc_586e4b:
lea eax, [esi + 8]
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], ecx
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 02Ch], eax
je short loc_586e73
lea edx, [esp + 024h]
push edx
call near ptr _ZN10CEntryExit33GetPositionRelativeToOutsideWorldER7CVector
loc_586e73:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 010h], eax
lea edx, [esp + 010h]
lea eax, [esp + 018h]
push edx
push eax
mov dword ptr [esp + 01Ch], ecx
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea ecx, [esp + 020h]
push ecx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp dword ptr [esp + 040h]
mov edx, dword ptr [esp + 040h]
push edx
call near ptr _ZN6CRadar18CalculateBlipAlphaEf
mov byte ptr [esp + 01Ch], al
mov al, byte ptr ds:[_ZN11CTheScripts14RadarZoomValueE]
add esp, 010h
test al, al
je short loc_586ec2
mov dword ptr [esp + 034h], 0437F0000h
loc_586ec2:
mov dl, byte ptr [esi + 025h]
test dl, 020h
jne short loc_586ece
mov byte ptr [esp + 0Ch], bl
loc_586ece:
lea eax, [esp + 018h]
push eax
lea ecx, [esp + 014h]
push ecx
call near ptr _ZN6CRadar32TransformRadarPointToScreenSpaceER9CVector2DRKS0_
mov al, byte ptr [esp + 040h]
add esp, 8
test al, al
mov al, byte ptr [esi + 024h]
je short loc_586f4b
test al, al
je near ptr loc_586ff0
test dl, 4
je short loc_586f16
fld dword ptr [esp + 034h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jnp short loc_586f16
mov al, byte ptr ds:[unk_ba67a1]
test al, al
je near ptr loc_586ff0
loc_586f16:
push edi
call near ptr _ZN6CRadar23HasThisBlipBeenRevealedEi
add esp, 4
test al, al
je near ptr loc_586ff0
movsx cx, byte ptr [esi + 024h]
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
push 0FFh
push edx
push eax
push ecx
call near ptr _ZN6CRadar15DrawRadarSpriteEtffh
add esp, 010h
pop edi
pop esi
pop ebx
add esp, 024h
ret
loc_586f4b:
test al, al
jne near ptr loc_586ff0
mov edx, dword ptr [esp + 02Ch]
lea eax, [esp + 018h]
push 0
push eax
mov dword ptr [esp + 03Ch], edx
call near ptr _Z29FindPlayerCentreOfWorldForMapi
fld dword ptr [esp + 03Ch]
fsub dword ptr ds:[unk_858ca0]
add esp, 8
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jne short loc_586f86
mov byte ptr [esp + 034h], 0
jmp short loc_586fa5
loc_586f86:
fld dword ptr [esp + 034h]
mov byte ptr [esp + 034h], 1
fadd dword ptr ds:[unk_858b90]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 5
jnp short loc_586fa5
mov byte ptr [esp + 034h], 2
loc_586fa5:
mov al, byte ptr ds:[unk_ba67a1]
test al, al
je short loc_586fb7
mov al, byte ptr ds:[unk_ba678f]
test al, al
je short loc_586ff0
loc_586fb7:
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 0Ch]
push ecx
push edx
movsx edx, word ptr [esi + 01Ch]
mov eax, ebx
shr eax, 8
push eax
mov eax, dword ptr [esp + 020h]
mov ecx, ebx
shr ecx, 010h
push ecx
mov ecx, dword ptr [esp + 020h]
shr ebx, 018h
push ebx
push edx
push eax
push ecx
call near ptr _ZN6CRadar24ShowRadarTraceWithHeightEffjhhhhh
push edi
push 1
call near ptr _ZN6CRadar19AddBlipToLegendListEhi
add esp, 028h
loc_586ff0:
pop edi
pop esi
pop ebx
add esp, 024h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
