.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern RenderFontBuffer:near
extern _Z17FindPlayerVehicleib:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN20CAERadioTrackManager19GetRadioStationNameEa:near
extern _ZN20CAERadioTrackManager20IsVehicleRadioActiveEv:near
extern _ZN5CFont10SetJustifyEh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer11m_CodePauseE:byte
extern _ZN6CTimer11m_UserPauseE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CReplay4ModeE:byte
extern unk_858c20:byte
extern unk_858cc8:byte
extern unk_858f8c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_b6f065:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN20CAERadioTrackManager23DisplayRadioStationNameEv
public loc_4e9ebf
public loc_4e9ee7
public loc_4e9eef
public loc_4e9fa6
public loc_4e9fba
public loc_4ea003
.text segment byte public use32 'CODE'
_ZN20CAERadioTrackManager23DisplayRadioStationNameEv:
push ecx
mov al, byte ptr ds:[_ZN6CTimer11m_UserPauseE]
test al, al
push esi
mov esi, ecx
jne near ptr loc_4ea003
mov al, byte ptr ds:[_ZN6CTimer11m_CodePauseE]
test al, al
jne near ptr loc_4ea003
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne near ptr loc_4ea003
push 0
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
test eax, eax
je near ptr loc_4ea003
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je near ptr loc_4ea003
mov al, byte ptr [esi + 1]
test al, al
je short loc_4e9ebf
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager20IsVehicleRadioActiveEv
test al, al
je short loc_4e9ebf
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, 09C4h
mov dword ptr [esi + 054h], eax
mov byte ptr [esi + 1], 0
loc_4e9ebf:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 054h]
jae near ptr loc_4ea003
movsx eax, byte ptr [esi + 0ADh]
add eax, dword ptr [esi + 06Ch]
je near ptr loc_4ea003
test eax, eax
jg short loc_4e9ee7
add eax, 0Dh
jmp short loc_4e9eef
loc_4e9ee7:
cmp eax, 0Eh
jl short loc_4e9eef
sub eax, 0Dh
loc_4e9eef:
push edi
push eax
mov ecx, esi
call near ptr _ZN20CAERadioTrackManager19GetRadioStationNameEa
push 2
mov edi, eax
call near ptr _ZN5CFont12SetFontStyleEh
push 0
call near ptr _ZN5CFont10SetJustifyEh
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
add esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858cc8]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 1
call near ptr _ZN5CFont7SetEdgeEa
add esp, 018h
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
mov eax, dword ptr [esi + 06Ch]
add esp, 4
test eax, eax
jne short loc_4e9fa6
mov eax, dword ptr [esi + 070h]
test eax, eax
jne short loc_4e9fa6
push 6
lea eax, [esp + 0Ch]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov ecx, dword ptr [eax]
push ecx
jmp short loc_4e9fba
loc_4e9fa6:
push 8
lea edx, [esp + 0Ch]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov eax, dword ptr [eax]
push eax
loc_4e9fba:
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
cdq
fmul dword ptr ds:[unk_859524]
add esp, 4
sub eax, edx
fmul dword ptr ds:[unk_858f8c]
push edi
sub esp, 8
sar eax, 1
fstp dword ptr [esp + 4]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop edi
pop esi
add esp, 4
jmp near ptr RenderFontBuffer
loc_4ea003:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
