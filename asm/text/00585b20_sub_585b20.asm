.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z29FindPlayerCentreOfWorldForMapi:near
extern _ZN11CTheScripts18bPlayerIsOffTheMapE:byte
extern _ZN11CTheScripts23HideAllFrontEndMapBlipsE:byte
extern _ZN6CRadar15InitFrontEndMapEv:near
extern _ZN6CRadar15LimitRadarPointER9CVector2D:near
extern _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_:near
extern unk_8653f0:byte
extern unk_8653f4:byte
extern unk_ba67a1:byte
extern unk_ba67ac:byte
extern unk_ba67b0:byte
extern unk_ba67b4:byte
extern unk_ba67b8:byte
extern unk_ba67bc:byte
public sub_585b20
public loc_585b62
public loc_585b72
public loc_585be6
.text segment byte public use32 'CODE'
sub_585b20:
sub esp, 01Ch
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_585be6
mov byte ptr ds:[unk_ba67a1], 1
call near ptr _ZN6CRadar15InitFrontEndMapEv
lea eax, [esp + 010h]
push 0
push eax
call near ptr _Z29FindPlayerCentreOfWorldForMapi
mov al, byte ptr ds:[_ZN11CTheScripts23HideAllFrontEndMapBlipsE]
add esp, 8
test al, al
jne short loc_585b62
mov al, byte ptr ds:[_ZN11CTheScripts18bPlayerIsOffTheMapE]
test al, al
je short loc_585b72
loc_585b62:
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 010h], 0
loc_585b72:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
lea eax, [esp + 8]
mov dword ptr [esp + 8], ecx
push eax
lea ecx, [esp + 4]
push ecx
mov dword ptr [esp + 014h], edx
call near ptr _ZN6CRadar35TransformRealWorldPointToRadarSpaceER9CVector2DRKS0_
lea edx, [esp + 8]
push edx
call near ptr _ZN6CRadar15LimitRadarPointER9CVector2D
fstp st(0)
fld dword ptr ds:[unk_ba67ac]
mov eax, dword ptr [esp + 01Ch]
fmul dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
mov dword ptr ds:[unk_ba67b8], eax
fsubr dword ptr ds:[unk_8653f4]
mov dword ptr ds:[unk_ba67bc], ecx
mov byte ptr ds:[unk_ba67a1], 0
fstp dword ptr ds:[unk_ba67b0]
fld dword ptr ds:[unk_ba67ac]
fmul dword ptr [esp + 4]
fadd dword ptr ds:[unk_8653f0]
fstp dword ptr ds:[unk_ba67b4]
loc_585be6:
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
