.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern CHud__HelpMessageDisplayTime:byte
extern CHud__HelpMessagePermanence:byte
extern CHud__HelpMessageSound:byte
extern HudColour:byte
extern TheText:byte
extern _?StyledText_5:byte
extern _Z13FindPlayerPedi:near
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN12CAudioEngine24ReportFrontendAudioEventEiff:near
extern _ZN12CCutsceneMgr10ms_runningE:byte
extern _ZN4CHud12m_BigMessageE:byte
extern _ZN4CHud13m_HelpMessageE:byte
extern _ZN4CHud17m_LastHelpMessageE:byte
extern _ZN4CHud18m_HelpMessageQuickE:byte
extern _ZN4CHud18m_HelpMessageStateE:byte
extern _ZN4CHud18m_HelpMessageTimerE:byte
extern _ZN4CHud20m_HelpMessageToPrintE:byte
extern _ZN5CFont10SetJustifyEh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetAlphaFadeEf:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14GetNumberLinesEffPt:near
extern _ZN5CFont14GetStringWidthEPthh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont18SetBackgroundColorE5CRGBA:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats12GetStatValueEt:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN8CGarages15MessageIDStringE:byte
extern _ZN9CMessages13GxtStringCopyEPcS0_t:near
extern _ZN9CMessages16GxtStringCompareEPcS0_t:near
extern _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_:near
extern _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv:near
extern __ftol2:near
extern _max_0:near
extern aStat00D:byte
extern aStat0D:byte
extern aStatD:byte
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern gGxtString:byte
extern gString:byte
extern sprintf:near
extern statid:byte
extern textBoxWidth:byte
extern textBoxYOffset:byte
extern unk_858628:byte
extern unk_85862c:byte
extern unk_858a48:byte
extern unk_858b38:byte
extern unk_858b90:byte
extern unk_858c4c:byte
extern unk_858c8c:byte
extern unk_858cc8:byte
extern unk_858ccc:byte
extern unk_858cdc:byte
extern unk_858f14:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859990:byte
extern unk_859a94:byte
extern unk_859ad8:byte
extern unk_86322c:byte
extern unk_86503c:byte
extern unk_8665bc:byte
extern unk_866c14:byte
extern unk_866c18:byte
extern unk_b6f065:byte
extern unk_ba6793:byte
extern unk_baa468:byte
extern unk_baa46c:byte
extern unk_c09928:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud12DrawHelpTextEv
public loc_58b731
public loc_58b826
public loc_58b836
public loc_58b84d
public loc_58b875
public loc_58b8d4
public loc_58b918
public loc_58b926
public loc_58b984
public loc_58b99c
public loc_58b9ed
public loc_58b9ef
public loc_58ba01
public loc_58ba03
public loc_58bb04
public loc_58bb1f
public loc_58bb94
public loc_58bbec
public loc_58bc0b
public loc_58bc1c
public loc_58bc25
public loc_58bd97
public loc_58bdc3
public loc_58becc
public loc_58bfb8
public loc_58c00c
public loc_58c028
public loc_58c03d
public loc_58c047
public loc_58c050
public loc_58c064
.text segment byte public use32 'CODE'
_ZN4CHud12DrawHelpTextEv:
mov al, byte ptr ds:[_ZN4CHud13m_HelpMessageE]
sub esp, 018h
test al, al
push ebx
push ebp
push esi
push edi
db 0Fh,084h,049h,09h,00h,00h ; je 0x58c03d
push 0190h
push offset _ZN4CHud17m_LastHelpMessageE
push offset _ZN4CHud13m_HelpMessageE
call near ptr _ZN9CMessages16GxtStringCompareEPcS0_t
add esp, 0Ch
test al, al
mov edi, 4
mov esi, 2
db 0Fh,085h,030h,01h,00h,00h ; jne 0x58b84d
mov eax, dword ptr ds:[_ZN4CHud18m_HelpMessageStateE]
cmp eax, edi
db 0Fh,087h,0Ch,01h,00h,00h ; ja 0x58b836
db 0FFh,024h,085h,050h,0C0h,058h,00h ; jmp dword ptr [eax*4 + 0x58c050]
loc_58b731:
push 0190h
xor ebx, ebx
push offset _ZN4CHud13m_HelpMessageE
push offset _ZN4CHud20m_HelpMessageToPrintE
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], esi
mov dword ptr ds:[_ZN4CHud18m_HelpMessageQuickE], ebx
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], ebx
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
push 1
call near ptr _ZN5CFont14SetOrientationEh
push ebx
call near ptr _ZN5CFont10SetJustifyEh
fild dword ptr ds:[unk_c17044]
add esp, 010h
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_86322c]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[unk_858a48]
faddp st(1), st(0)
fxch st(1)
fmul dword ptr ds:[unk_858b90]
fsubp st(1), st(0)
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
push 1
call near ptr _ZN5CFont12SetFontStyleEh
push 1
push 1
call near ptr _ZN5CFont13SetBackgroundEhh
push ebx
call near ptr _ZN5CFont21SetDropShadowPositionEa
fild dword ptr ds:[unk_c17048]
add esp, 014h
push offset _ZN4CHud20m_HelpMessageToPrintE
fmul dword ptr ds:[unk_859524]
sub esp, 8
fmul dword ptr ds:[unk_859ad8]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_86322c]
fstp dword ptr [esp]
call near ptr _ZN5CFont14GetNumberLinesEffPt
movsx eax, ax
add eax, 3
mov dword ptr [esp + 028h], eax
add esp, 8
fild dword ptr [esp + 020h]
fstp dword ptr ds:[CHud__HelpMessageDisplayTime]
fild dword ptr ds:[unk_c17044]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
add esp, 4
push 03F800000h
push ebx
push 020h
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine24ReportFrontendAudioEventEiff
jmp short loc_58b836
loc_58b826:
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], edi
mov dword ptr ds:[_ZN4CHud18m_HelpMessageQuickE], 5
loc_58b836:
push 0190h
push offset _ZN4CHud13m_HelpMessageE
push offset _ZN4CHud17m_LastHelpMessageE
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 0Ch
loc_58b84d:
mov eax, dword ptr ds:[_ZN4CHud18m_HelpMessageStateE]
xor ebp, ebp
cmp eax, ebp
mov dword ptr [esp + 010h], 043480000h
db 0Fh,084h,0E3h,07h,00h,00h ; je 0x58c047
dec eax
cmp eax, 3
db 0Fh,087h,095h,01h,00h,00h ; ja 0x58ba03
db 0FFh,024h,085h,064h,0C0h,058h,00h ; jmp dword ptr [eax*4 + 0x58c064]
loc_58b875:
mov al, byte ptr ds:[unk_b6f065]
test al, al
jne near ptr loc_58ba03
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE]
lea edx, [ecx + eax*2]
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], edx
fild dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_58b984
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], ebp
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], 1
jmp near ptr loc_58b984
loc_58b8d4:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE]
neg eax
lea edx, [ecx + eax*2]
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], edx
fild dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_58b918
mov al, byte ptr ds:[unk_b6f065]
test al, al
je short loc_58b984
loc_58b918:
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], ebp
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], ebp
jmp short loc_58b984
loc_58b926:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE]
neg eax
lea edx, [ecx + eax*2]
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], edx
fild dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58b984
push 0190h
push offset _ZN4CHud17m_LastHelpMessageE
push offset _ZN4CHud20m_HelpMessageToPrintE
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], ebp
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], esi
call near ptr _ZN9CMessages13GxtStringCopyEPcS0_t
add esp, 0Ch
loc_58b984:
fild dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[unk_858a48]
fstp dword ptr [esp + 010h]
jmp short loc_58ba03
loc_58b99c:
mov al, byte ptr ds:[CHud__HelpMessagePermanence]
test al, al
mov ecx, 0258h
mov dword ptr [esp + 010h], 043480000h
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], ecx
jne short loc_58ba03
fild dword ptr ds:[_ZN4CHud18m_HelpMessageQuickE]
fld dword ptr ds:[CHud__HelpMessageDisplayTime]
fmul dword ptr ds:[unk_858c4c]
fld st(1)
fcompp
fnstsw ax
test ah, 041h
je short loc_58b9ed
mov al, byte ptr ds:[CHud__HelpMessageSound]
test al, al
je short loc_58ba01
fcomp dword ptr ds:[unk_859a94]
fnstsw ax
test ah, 041h
jne short loc_58ba03
jmp short loc_58b9ef
loc_58b9ed:
fstp st(0)
loc_58b9ef:
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], 3
mov dword ptr ds:[_ZN4CHud18m_HelpMessageTimerE], ecx
jmp short loc_58ba03
loc_58ba01:
fstp st(0)
loc_58ba03:
mov al, byte ptr ds:[_ZN12CCutsceneMgr10ms_runningE]
test al, al
jne near ptr loc_58c047
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ebx, dword ptr ds:[_ZN4CHud18m_HelpMessageQuickE]
add ebx, eax
mov eax, dword ptr [esp + 010h]
push eax
mov dword ptr ds:[_ZN4CHud18m_HelpMessageQuickE], ebx
call near ptr _ZN5CFont12SetAlphaFadeEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858f14]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_8665bc]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
mov ax, word ptr ds:[statid]
add esp, 8
cmp ax, bp
jne near ptr loc_58bbec
mov al, byte ptr ds:[_ZN4CHud12m_BigMessageE]
test al, al
jne near ptr loc_58c028
mov al, byte ptr ds:[_?StyledText_5]
test al, al
jne near ptr loc_58c028
mov al, byte ptr ds:[_ZN8CGarages15MessageIDStringE]
test al, al
jne near ptr loc_58c028
push 1
call near ptr _ZN5CFont14SetOrientationEh
push ebp
call near ptr _ZN5CFont10SetJustifyEh
fild dword ptr ds:[unk_c17044]
add esp, 8
push ecx
fmul dword ptr ds:[unk_859520]
fld dword ptr ds:[unk_858a48]
fmul st(0), st(1)
fld st(1)
fmul dword ptr ds:[textBoxWidth]
fcomp st(1)
fnstsw ax
test ah, 044h
jnp short loc_58bb04
fstp st(0)
fld dword ptr ds:[textBoxWidth]
fsub dword ptr ds:[unk_858b90]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr ds:[unk_86322c]
faddp st(1), st(0)
fstp dword ptr [esp]
jmp short loc_58bb1f
loc_58bb04:
fld st(1)
fmul dword ptr ds:[unk_86322c]
fadd st(0), st(1)
fxch st(2)
fmul dword ptr ds:[unk_858b90]
fsubp st(2), st(0)
fxch st(1)
fstp dword ptr [esp]
fstp st(0)
loc_58bb1f:
call near ptr _ZN5CFont8SetWrapxEf
add esp, 4
push 1
call near ptr _ZN5CFont12SetFontStyleEh
push 1
push 1
call near ptr _ZN5CFont13SetBackgroundEhh
push ebp
call near ptr _ZN5CFont21SetDropShadowPositionEa
fld dword ptr [esp + 020h]
add esp, 010h
call near ptr __ftol2
lea ecx, [esp + 01Ch]
push eax
push ebp
push ebp
push ebp
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont18SetBackgroundColorE5CRGBA
add esp, 4
push edi
lea edx, [esp + 020h]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
mov cl, byte ptr ds:[unk_b6f065]
add esp, 4
xor al, al
test cl, cl
je short loc_58bb94
mov cl, byte ptr ds:[unk_ba6793]
test cl, cl
jne short loc_58bb94
mov al, 038h
loc_58bb94:
fild dword ptr ds:[unk_c17048]
movzx ecx, al
add ecx, 096h
mov dword ptr [esp + 01Ch], ecx
fmul dword ptr ds:[unk_859524]
push offset _ZN4CHud20m_HelpMessageToPrintE
fild dword ptr [esp + 020h]
sub esp, 8
fsub dword ptr ds:[textBoxYOffset]
fmul dword ptr ds:[unk_858cc8]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr ds:[unk_859ad8]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_86322c]
jmp near ptr loc_58c00c
loc_58bbec:
mov cl, byte ptr ds:[unk_b6f065]
test cl, cl
jne near ptr loc_58c028
db 066h,03Dh,0Ah,00h ; cmp ax, 0xa
jae short loc_58bc0b
movzx edx, ax
push edx
push offset aStat00D
jmp short loc_58bc25
loc_58bc0b:
db 066h,03Dh,064h,00h ; cmp ax, 0x64
jae short loc_58bc1c
movzx eax, ax
push eax
push offset aStat0D
jmp short loc_58bc25
loc_58bc1c:
movzx ecx, ax
push ecx
push offset aStatD
loc_58bc25:
push offset gString
call near ptr sprintf
add esp, 0Ch
push 1
call near ptr _ZN5CFont14SetOrientationEh
push ebp
call near ptr _ZN5CFont10SetJustifyEh
fild dword ptr ds:[unk_c17044]
add esp, 4
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
push 1
call near ptr _ZN5CFont12SetFontStyleEh
push 1
push 1
call near ptr _ZN5CFont13SetBackgroundEhh
push ebp
call near ptr _ZN5CFont21SetDropShadowPositionEa
fld dword ptr [esp + 024h]
add esp, 014h
call near ptr __ftol2
xor ebx, ebx
mov bl, al
lea ecx, [esp + 01Ch]
push ebx
push ebp
push ebp
push ebp
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont18SetBackgroundColorE5CRGBA
add esp, 4
push edi
lea eax, [esp + 020h]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17044]
add esp, 4
push ebp
fmul dword ptr ds:[unk_859520]
push 1
push offset gString
mov ecx, offset TheText
fstp dword ptr [esp + 020h]
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN5CFont14GetStringWidthEPthh
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_86322c]
add esp, 8
faddp st(1), st(0)
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_85862c]
faddp st(1), st(0)
fstp dword ptr [esp + 01Ch]
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858c8c]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
fild dword ptr ds:[unk_c17048]
add esp, 4
push offset gString
mov ecx, offset TheText
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 014h]
call near ptr _ZN5CText3GetEPKc
fld dword ptr ds:[fTrainPlaneLODDistance]
push eax
fsub dword ptr ds:[textBoxYOffset]
fmul dword ptr ds:[unk_858cc8]
fmul dword ptr [esp + 014h]
sub esp, 8
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_859ad8]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_86322c]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
push offset gGxtString
push offset unk_866c18
call near ptr _Z14AsciiToGxtCharPKcPc
xor eax, eax
mov ax, word ptr ds:[statid]
add esp, 014h
cmp ax, 0150h
je short loc_58bd97
push eax
call near ptr _ZN6CStats12GetStatValueEt
add esp, 4
jmp short loc_58bdc3
loc_58bd97:
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
imul ecx, ecx, 02D4h
add esp, 4
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership27CountMembersExcludingLeaderEv
mov dword ptr [esp + 01Ch], eax
fild dword ptr [esp + 01Ch]
loc_58bdc3:
mov dl, byte ptr ds:[_ZN4CHud20m_HelpMessageToPrintE]
fstp dword ptr [esp + 01Ch]
cmp dl, byte ptr ds:[gGxtString]
push ebx
jne near ptr loc_58becc
push 1
lea eax, [esp + 028h]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
push ebx
push edi
lea ecx, [esp + 02Ch]
push ecx
mov ecx, offset HudColour
mov esi, eax
call near ptr _ZN11CHudColours6GetRGBEhh
movzx edx, word ptr ds:[unk_baa46c]
mov dword ptr [esp + 014h], edx
mov ecx, dword ptr [esi]
mov edx, dword ptr [eax]
fild dword ptr [esp + 014h]
push ecx
push edx
push ebp
fdivr dword ptr ds:[fOne]
push ebp
push 040400000h
push ecx
fstp dword ptr [esp + 02Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_baa468]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
call near ptr _max_0
add esp, 8
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858628]
push eax
push 040000000h
push ecx
fstp dword ptr [esp]
call near ptr _max_0
add esp, 4
fstp dword ptr [esp]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858ccc]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_86503c]
push eax
call near ptr __ftol2
fld dword ptr ds:[unk_859990]
fsub dword ptr ds:[textBoxYOffset]
fmul dword ptr ds:[unk_858cc8]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859ad8]
push eax
mov eax, dword ptr [esp + 038h]
faddp st(1), st(0)
push ecx
fstp dword ptr [esp]
push eax
jmp near ptr loc_58bfb8
loc_58becc:
push ebp
lea ecx, [esp + 02Ch]
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
push ebx
push edi
lea edx, [esp + 028h]
push edx
mov ecx, offset HudColour
mov esi, eax
call near ptr _ZN11CHudColours6GetRGBEhh
movzx ecx, word ptr ds:[unk_baa46c]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [esi]
mov eax, dword ptr [eax]
fild dword ptr [esp + 014h]
push edx
push eax
push ebp
fdivr dword ptr ds:[fOne]
push ebp
push 040400000h
push ecx
fstp dword ptr [esp + 02Ch]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_baa468]
fmul dword ptr ds:[unk_858628]
fstp dword ptr [esp]
call near ptr _max_0
add esp, 8
call near ptr __ftol2
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_858628]
push eax
push 040000000h
push ecx
fstp dword ptr [esp]
call near ptr _max_0
add esp, 4
fstp dword ptr [esp]
fld dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858ccc]
call near ptr __ftol2
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_86503c]
push eax
call near ptr __ftol2
fld dword ptr ds:[unk_859990]
fsub dword ptr ds:[textBoxYOffset]
fmul dword ptr ds:[unk_858cc8]
fld dword ptr [esp + 02Ch]
fmul dword ptr ds:[unk_859ad8]
push eax
push ecx
mov ecx, dword ptr [esp + 03Ch]
faddp st(1), st(0)
fstp dword ptr [esp]
push ecx
loc_58bfb8:
call near ptr _ZN9CSprite2d12DrawBarChartEffthfahh5CRGBAS0_
fild dword ptr ds:[unk_c17048]
add esp, 028h
push offset _ZN4CHud20m_HelpMessageToPrintE
fmul dword ptr ds:[unk_859524]
sub esp, 8
fld dword ptr ds:[fTrainPlaneLODDistance]
fsub dword ptr ds:[textBoxYOffset]
fmul dword ptr ds:[unk_858cc8]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr ds:[unk_859ad8]
faddp st(1), st(0)
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866c14]
fadd dword ptr [esp + 024h]
loc_58c00c:
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
fild dword ptr ds:[unk_c17044]
add esp, 8
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
add esp, 4
loc_58c028:
push 0437F0000h
call near ptr _ZN5CFont12SetAlphaFadeEf
add esp, 4
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_58c03d:
mov dword ptr ds:[_ZN4CHud18m_HelpMessageStateE], 0
loc_58c047:
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
db 090h
loc_58c050:
dd offset loc_58b731
db 026h,0B8h,058h,00h,026h,0B8h,058h,00h,026h,0B8h,058h,00h,026h,0B8h,058h,00h
loc_58c064:
dd offset loc_58b99c
db 075h,0B8h,058h,00h,0D4h,0B8h,058h,00h,026h,0B9h,058h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
