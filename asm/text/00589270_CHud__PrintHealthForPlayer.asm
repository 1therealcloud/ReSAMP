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
extern unk_866bb8:byte
extern unk_b7cee7:byte
extern unk_c17044:byte
extern unk_c17048:byte
public CHud__PrintHealthForPlayer
public loc_58928d
public loc_5892b8
public loc_58939e
public loc_58939f
.text segment byte public use32 'CODE'
CHud__PrintHealthForPlayer:
sub esp, 0Ch
cmp word ptr ds:[_ZN4CHud13m_ItemToFlashE], 4
push ebx
mov bl, byte ptr ds:[_ZN6CTimer14m_FrameCounterE]
jne short loc_58928d
test bl, 8
je near ptr loc_58939f
loc_58928d:
push esi
mov esi, dword ptr [esp + 018h]
imul esi, esi, 0190h
mov eax, dword ptr [esi + _ZN6CWorld7PlayersE]
fld dword ptr [eax + 0540h]
call near ptr __ftol2
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jge short loc_5892b8
test bl, 8
je near ptr loc_58939e
loc_5892b8:
movzx ecx, byte ptr [esi + unk_b7cee7]
fild dword ptr ds:[unk_c17044]
mov dword ptr [esp + 8], ecx
push edi
fmul dword ptr ds:[unk_859520]
push 0Ah
fimul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_866bb8]
fstp dword ptr [esp + 010h]
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fdivr dword ptr [esp + 010h]
add esp, 4
call near ptr __ftol2
mov edx, dword ptr [esi + _ZN6CWorld7PlayersE]
fld dword ptr [edx + 0540h]
push 0
fmul dword ptr ds:[unk_858628]
push 0
push 0
push 0
mov edi, eax
movzx eax, byte ptr [esi + unk_b7cee7]
mov dword ptr [esp + 01Ch], eax
lea ecx, [esp + 020h]
fidiv dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
push 0
lea ecx, [esp + 018h]
push ecx
mov ecx, offset HudColour
mov esi, eax
call near ptr _ZN11CHudColours7GetRGBAEh
fild dword ptr ds:[unk_c17048]
mov edx, dword ptr [esi]
mov eax, dword ptr [eax]
fmul dword ptr ds:[unk_859524]
mov ecx, dword ptr [esp + 0Ch]
push edx
push eax
push 1
push 0
fmul dword ptr ds:[unk_85eed4]
push 0
push ecx
call near ptr __ftol2
fild dword ptr [esp + 03Ch]
movzx edx, di
mov dword ptr [esp + 024h], edx
push eax
push edi
sub esp, 8
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866bb8]
fisub dword ptr [esp + 034h]
fiadd dword ptr [esp + 048h]
fstp dword ptr [esp]
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
add esp, 028h
pop edi
loc_58939e:
pop esi
loc_58939f:
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
