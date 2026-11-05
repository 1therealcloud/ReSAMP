.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CounterFlashTimer:byte
extern CounterOnLastFrame:byte
extern HudColour:byte
extern TheText:byte
extern TimerFlashTimer:byte
extern TimerOnLastFrame:byte
extern _?StyledText_5:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN4CHud20GetYPosBasedOnHealthEhfa:near
extern _ZN4CHud31bScriptForceDisplayWithCountersE:byte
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
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN8CGarages15MessageIDStringE:byte
extern _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_:near
extern __ftol2:near
extern atoi:near
extern g_blendDist_:byte
extern unk_858628:byte
extern unk_858b44:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858c90:byte
extern unk_858ccc:byte
extern unk_85950c:byte
extern unk_859518:byte
extern unk_85951c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_85991c:byte
extern unk_85eed4:byte
extern unk_866bb4:byte
extern unk_866c10:byte
extern unk_b7cf28:byte
extern unk_b7d077:byte
extern unk_ba178c:byte
extern unk_ba1796:byte
extern unk_ba17c0:byte
extern unk_ba1806:byte
extern unk_ba1807:byte
extern unk_ba18d8:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud17DrawMissionTimersEv
public loc_58b19c
public loc_58b24c
public loc_58b2f8
public loc_58b307
public loc_58b30f
public loc_58b341
public loc_58b347
public loc_58b368
public loc_58b39a
public loc_58b42a
public loc_58b483
public loc_58b49b
public loc_58b49d
public loc_58b4b4
public loc_58b4d2
public loc_58b4f2
public loc_58b505
public loc_58b59a
public loc_58b663
public loc_58b6ae
public loc_58b6c9
public loc_58b6cc
.text segment byte public use32 'CODE'
_ZN4CHud17DrawMissionTimersEv:
mov al, byte ptr ds:[_?StyledText_5]
sub esp, 0F0h
test al, al
je short loc_58b19c
mov al, byte ptr ds:[_ZN4CHud31bScriptForceDisplayWithCountersE]
test al, al
je near ptr loc_58b6cc
loc_58b19c:
mov al, byte ptr ds:[_ZN8CGarages15MessageIDStringE]
test al, al
jne near ptr loc_58b6cc
fild dword ptr ds:[unk_c17048]
push ebx
mov bl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push esi
fmul dword ptr ds:[unk_859524]
push edi
xor ecx, ecx
mov cl, bl
fst dword ptr [esp + 0Ch]
push 0Ch
fmul dword ptr ds:[unk_859518]
push 0Ch
fstp dword ptr [esp + 018h]
mov eax, dword ptr [esp + 018h]
push eax
push ecx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
add esp, 8
push 1
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 018h]
add esp, 0Ch
fmul dword ptr ds:[g_blendDist_]
push 0Ch
push 0Ch
push ecx
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp]
push ebx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
add esp, 8
push 1
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 01Ch]
mov eax, dword ptr ds:[unk_b7cf28]
xor edi, edi
add esp, 0Ch
cmp eax, edi
je short loc_58b24c
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c90]
fld dword ptr [esp + 014h]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_58b24c:
push 1
call near ptr _ZN5CFont15SetProportionalEh
push edi
push edi
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
add esp, 4
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 2
call near ptr _ZN5CFont14SetOrientationEh
push edi
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 2
call near ptr _ZN5CFont12SetFontStyleEh
fild dword ptr ds:[unk_c17044]
add esp, 010h
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85951c]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 8
push 0FFh
push edi
push edi
push edi
lea ecx, [esp + 02Ch]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
mov esi, dword ptr ds:[unk_b7cf28]
mov bl, byte ptr ds:[unk_ba17c0]
add esp, 4
cmp esi, edi
je short loc_58b2f8
test bl, bl
jne short loc_58b2f8
mov byte ptr ds:[TimerOnLastFrame], bl
loc_58b2f8:
mov ecx, offset CounterOnLastFrame
mov eax, offset unk_ba1806
mov edx, 4
loc_58b307:
cmp byte ptr [eax], 0
jne short loc_58b30f
mov byte ptr [ecx], 0
loc_58b30f:
add eax, 044h
inc ecx
dec edx
jne short loc_58b307
cmp byte ptr ds:[unk_ba18d8], 1
jne near ptr loc_58b6c9
cmp bl, 1
jne near ptr loc_58b42a
mov al, byte ptr ds:[TimerOnLastFrame]
test al, al
jne short loc_58b341
mov ax, 1
mov word ptr ds:[TimerFlashTimer], ax
jmp short loc_58b347
loc_58b341:
mov ax, word ptr ds:[TimerFlashTimer]
loc_58b347:
cmp ax, di
mov byte ptr ds:[TimerOnLastFrame], 1
je short loc_58b368
inc ax
db 066h,03Dh,032h,00h ; cmp ax, 0x32
mov word ptr ds:[TimerFlashTimer], ax
jle short loc_58b368
mov word ptr ds:[TimerFlashTimer], di
loc_58b368:
push 4
lea eax, [esp + 020h]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
mov al, byte ptr ds:[_ZN6CTimer14m_FrameCounterE]
add esp, 4
test al, 4
jne short loc_58b39a
cmp word ptr ds:[TimerFlashTimer], di
jne near ptr loc_58b49d
loc_58b39a:
lea edx, [esp + 034h]
push edx
push offset unk_ba1796
call near ptr _Z14AsciiToGxtCharPKcPc
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
mov esi, dword ptr [esp + 01Ch]
add esp, 8
fmul st(0), st(1)
lea eax, [esp + 034h]
push eax
push esi
fmul dword ptr ds:[unk_85950c]
push ecx
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
mov al, byte ptr ds:[unk_ba178c]
add esp, 0Ch
test al, al
je near ptr loc_58b49d
push offset unk_ba178c
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
push eax
push esi
fmul st(0), st(1)
push ecx
fld dword ptr ds:[unk_85950c]
fmul st(0), st(1)
fsubr st(0), st(2)
fxch st(1)
fmul dword ptr ds:[unk_85991c]
fsubp st(1), st(0)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
jmp short loc_58b49d
loc_58b42a:
fild dword ptr ds:[unk_c17048]
push 0Ch
push ecx
xor ecx, ecx
fmul dword ptr ds:[unk_859524]
mov cl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_859518]
fstp dword ptr [esp]
push ecx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
movzx edx, byte ptr ds:[unk_b7d077]
mov dword ptr [esp + 024h], edx
add esp, 0Ch
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_866bb4]
fnstsw ax
test ah, 5
jp short loc_58b483
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858ccc]
fsubp st(1), st(0)
loc_58b483:
cmp esi, edi
fst dword ptr [esp + 010h]
je short loc_58b49b
fld dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858c90]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
loc_58b49b:
fstp st(0)
loc_58b49d:
mov dword ptr [esp + 0Ch], edi
mov ebx, offset CounterFlashTimer
mov esi, offset unk_ba1807
mov dword ptr [esp + 018h], 4
push ebp
loc_58b4b4:
cmp byte ptr [esi - 1], 1
jne near ptr loc_58b6ae
mov al, byte ptr [edi + CounterOnLastFrame]
test al, al
jne short loc_58b4d2
cmp byte ptr [esi], 1
jne short loc_58b4d2
mov word ptr [ebx], 1
loc_58b4d2:
xor eax, eax
mov ax, word ptr [ebx]
test ax, ax
mov byte ptr [edi + CounterOnLastFrame], 1
je short loc_58b4f2
inc eax
db 066h,03Dh,032h,00h ; cmp ax, 0x32
mov word ptr [ebx], ax
jle short loc_58b4f2
mov word ptr [ebx], 0
loc_58b4f2:
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 4
jne short loc_58b505
cmp word ptr [ebx], 0
jne near ptr loc_58b6ae
loc_58b505:
mov al, byte ptr [esi + 1]
mov byte ptr [esp + 028h], al
mov ecx, dword ptr [esp + 028h]
push ecx
lea edx, [esp + 038h]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
add esp, 4
cmp word ptr [esi - 02Dh], 1
fmul dword ptr ds:[unk_859524]
lea edx, [esi - 02Bh]
fld dword ptr ds:[g_blendDist_]
fmul st(0), st(1)
fimul dword ptr [esp + 010h]
fmul st(0), st(1)
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
fstp st(0)
je short loc_58b59a
lea ecx, [esp + 038h]
push ecx
push edx
call near ptr _Z14AsciiToGxtCharPKcPc
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
mov ecx, dword ptr [esp + 020h]
add esp, 8
fmul st(0), st(1)
lea eax, [esp + 038h]
push eax
push ecx
fmul dword ptr ds:[unk_85950c]
push ecx
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
jmp near ptr loc_58b663
loc_58b59a:
push edx
call near ptr atoi
add esp, 4
push 0
push 0
mov edi, eax
mov al, byte ptr [esi + 1]
push 0
push 0
lea ecx, [esp + 03Ch]
mov byte ptr [esp + 034h], al
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [esp + 024h]
push ecx
lea edx, [esp + 034h]
push edx
mov ecx, offset HudColour
mov ebp, eax
call near ptr _ZN11CHudColours7GetRGBAEh
fild dword ptr ds:[unk_c17048]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ebp]
fmul dword ptr ds:[unk_859524]
movsx eax, di
fild dword ptr ds:[unk_c17044]
push ecx
fld dword ptr ds:[unk_859520]
mov dword ptr [esp + 024h], eax
push edx
fmul st(0), st(1)
push 1
fld dword ptr ds:[unk_866c10]
push 0
push 0
fmul st(0), st(1)
push ecx
fild dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c58]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
fld st(3)
fmul dword ptr ds:[unk_85eed4]
call near ptr __ftol2
fld st(0)
push eax
call near ptr __ftol2
fxch st(3)
fmul dword ptr ds:[unk_858b44]
fadd dword ptr [esp + 034h]
push eax
sub esp, 8
fstp dword ptr [esp + 4]
fmul dword ptr ds:[unk_85950c]
fsubr st(0), st(1)
fsub st(0), st(2)
fstp dword ptr [esp]
fstp st(1)
fstp st(0)
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
mov edi, dword ptr [esp + 038h]
add esp, 028h
loc_58b663:
mov cl, byte ptr [esi - 037h]
test cl, cl
lea eax, [esi - 037h]
je short loc_58b6ae
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
mov ecx, dword ptr [esp + 018h]
push eax
fmul st(0), st(1)
push ecx
fld dword ptr ds:[unk_85950c]
push ecx
fmul st(0), st(1)
fsubr st(0), st(2)
fxch st(1)
fmul dword ptr ds:[unk_85991c]
fsubp st(1), st(0)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_58b6ae:
mov eax, dword ptr [esp + 01Ch]
inc edi
add esi, 044h
add ebx, 2
dec eax
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_58b4b4
pop ebp
loc_58b6c9:
pop edi
pop esi
pop ebx
loc_58b6cc:
add esp, 0F0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
