.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN4CHud13m_ItemToFlashE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld7PlayersE:byte
extern _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_:near
extern __ftol2:near
extern fOne:byte
extern unk_858628:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85eed4:byte
extern unk_86503c:byte
extern unk_b7cee8:byte
extern unk_c17044:byte
extern unk_c17048:byte
public CHud__PrintArmourForPlayer
public loc_5890ba
public loc_589183
public loc_589184
.text segment byte public use32 'CODE'
CHud__PrintArmourForPlayer:
sub esp, 0Ch
cmp word ptr ds:[_ZN4CHud13m_ItemToFlashE], 3
jne short loc_5890ba
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 8
je near ptr loc_589184
loc_5890ba:
push esi
mov esi, dword ptr [esp + 014h]
imul esi, esi, 0190h
mov eax, dword ptr [esi + _ZN6CWorld7PlayersE]
fld dword ptr [eax + 0548h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne near ptr loc_589183
push edi
push 0
push 0
push 0
push 0
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push 4
lea ecx, [esp + 014h]
push ecx
mov ecx, offset HudColour
mov edi, eax
call near ptr _ZN11CHudColours7GetRGBAEh
mov edx, dword ptr [edi]
mov ecx, dword ptr [esi + _ZN6CWorld7PlayersE]
push edx
movzx edx, byte ptr [esi + unk_b7cee8]
mov dword ptr [esp + 0Ch], edx
mov eax, dword ptr [eax]
push eax
fild dword ptr [esp + 010h]
push 1
push 0
push 0
fdivr dword ptr [ecx + 0548h]
push ecx
fmul dword ptr ds:[unk_858628]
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
fild dword ptr [esp + 03Ch]
push eax
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr [esp + 044h]
fstp dword ptr [esp]
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
add esp, 028h
pop edi
loc_589183:
pop esi
loc_589184:
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
