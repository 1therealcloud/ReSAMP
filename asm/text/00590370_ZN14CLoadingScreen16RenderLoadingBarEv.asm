.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _Z7RsTimerv:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN14CLoadingScreen11m_PauseTimeE:byte
extern _ZN14CLoadingScreen14m_bLegalScreenE:byte
extern _ZN14CLoadingScreen15m_PercentLoadedE:byte
extern _ZN14CLoadingScreen17m_TimeBarAppearedE:byte
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_:near
extern __ftol2:near
extern fZero:byte
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858a10:byte
extern unk_858b40:byte
extern unk_858c54:byte
extern unk_858cdc:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85a994:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN14CLoadingScreen16RenderLoadingBarEv
public loc_5904b2
public loc_5904c4
.text segment byte public use32 'CODE'
_ZN14CLoadingScreen16RenderLoadingBarEv:
sub esp, 010h
push esi
push edi
push 4
lea eax, [esp + 018h]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov cl, byte ptr [eax]
push 4
lea edx, [esp + 018h]
mov byte ptr [esp + 0Ch], cl
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov al, byte ptr [eax + 1]
push 4
lea ecx, [esp + 018h]
push ecx
mov ecx, offset HudColour
mov byte ptr [esp + 011h], al
call near ptr _ZN11CHudColours7GetRGBAEh
fild dword ptr ds:[unk_c17044]
mov dl, byte ptr [eax + 2]
mov byte ptr [esp + 0Ah], dl
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_858b40]
fmul st(0), st(1)
fstp dword ptr [esp + 014h]
fild dword ptr ds:[unk_c17048]
fld dword ptr ds:[unk_859524]
fmul st(0), st(1)
fst dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858a10]
fsubr st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fmul dword ptr ds:[unk_85a994]
call near ptr __ftol2
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_85862c]
mov esi, eax
call near ptr __ftol2
mov edi, eax
mov al, byte ptr ds:[_ZN14CLoadingScreen14m_bLegalScreenE]
test al, al
mov byte ptr [esp + 0Bh], 0FFh
jne near ptr loc_5904c4
fld dword ptr ds:[_ZN14CLoadingScreen15m_PercentLoadedE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_5904c4
fld dword ptr ds:[_ZN14CLoadingScreen15m_PercentLoadedE]
fcomp dword ptr ds:[unk_858628]
fnstsw ax
test ah, 5
jp short loc_5904c4
push 0
push 0
push 0
push 0
lea ecx, [esp + 01Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr ds:[_ZN14CLoadingScreen15m_PercentLoadedE]
push eax
mov eax, dword ptr [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push 1
push 0
push 0
push edx
push edi
push esi
push eax
push ecx
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
fld dword ptr ds:[_ZN14CLoadingScreen17m_TimeBarAppearedE]
fcomp dword ptr ds:[fZero]
add esp, 028h
fnstsw ax
test ah, 044h
jp short loc_5904c4
call near ptr _Z7RsTimerv
test eax, eax
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
jge short loc_5904b2
fadd dword ptr ds:[unk_858c54]
loc_5904b2:
fmul dword ptr ds:[unk_858cdc]
fsub dword ptr ds:[_ZN14CLoadingScreen11m_PauseTimeE]
fstp dword ptr ds:[_ZN14CLoadingScreen17m_TimeBarAppearedE]
loc_5904c4:
pop edi
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
