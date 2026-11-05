.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN4CHud13m_ItemToFlashE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_:near
extern __ftol2:near
extern unk_858628:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85eed4:byte
extern unk_86503c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public CHud__PrintBreathForPlayer
public loc_5891aa
public loc_58925b
.text segment byte public use32 'CODE'
CHud__PrintBreathForPlayer:
sub esp, 0Ch
cmp word ptr ds:[_ZN4CHud13m_ItemToFlashE], 0Ah
jne short loc_5891aa
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 8
je near ptr loc_58925b
loc_5891aa:
mov eax, dword ptr [esp + 010h]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
push esi
mov esi, dword ptr [ecx + 0480h]
push 8
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
add esp, 4
fdivr dword ptr [esi + 044h]
push 0
push 0
push 0
push 0
lea ecx, [esp + 018h]
fstp dword ptr [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
push 3
lea edx, [esp + 010h]
push edx
mov ecx, offset HudColour
mov esi, eax
call near ptr _ZN11CHudColours7GetRGBAEh
fld dword ptr [esp + 4]
mov ecx, dword ptr [esi]
fmul dword ptr ds:[unk_858628]
mov edx, dword ptr [eax]
push ecx
push edx
push 1
push 0
push 0
push ecx
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85eed4]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_86503c]
push eax
call near ptr __ftol2
fild dword ptr [esp + 038h]
push eax
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 040h]
fstp dword ptr [esp]
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
add esp, 028h
pop esi
loc_58925b:
add esp, 0Ch
ret
db 090h
.text ends
end
