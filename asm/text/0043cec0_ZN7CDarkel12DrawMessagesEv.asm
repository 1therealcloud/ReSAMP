.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern TheText:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN4CHud20GetYPosBasedOnHealthEhfa:near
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
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CDarkel11KillsNeededE:byte
extern _ZN7CDarkel13pStartMessageE:byte
extern _ZN7CDarkel17TimeOfFrenzyStartE:byte
extern _ZN7CDarkel25bStandardSoundAndMessagesE:byte
extern _ZN7CDarkel6StatusE:byte
extern _ZN7CDarkel9TimeLimitE:byte
extern _ZN7CReplay4ModeE:byte
extern _ZN9CMessages13AddBigMessageEPtjt:near
extern aD:byte
extern aD02d:byte
extern aKillpa:byte
extern gGxtString:byte
extern gString:byte
extern g_blendDist_:byte
extern sprintf:near
extern unk_858b8c:byte
extern unk_858c90:byte
extern unk_85950c:byte
extern unk_859518:byte
extern unk_85951c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_b7cf28:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN7CDarkel12DrawMessagesEv
public loc_43cee8
public loc_43cf0c
public loc_43cf13
public loc_43cf2e
public loc_43d095
public loc_43d0ff
public loc_43d12d
public loc_43d190
public loc_43d1ca
public loc_43d1d0
.text segment byte public use32 'CODE'
_ZN7CDarkel12DrawMessagesEv:
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
sub esp, 010h
cmp al, 1
db 0Fh,084h,0FAh,02h,00h,00h ; je 0x43d1ca
movzx eax, word ptr ds:[_ZN7CDarkel6StatusE]
dec eax
cmp eax, 3
db 0Fh,087h,0E9h,02h,00h,00h ; ja 0x43d1ca
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x43d1d0]
dd offset loc_43d1d0
loc_43cee8:
mov al, byte ptr ds:[_ZN7CDarkel25bStandardSoundAndMessagesE]
mov edx, dword ptr ds:[_ZN7CDarkel17TimeOfFrenzyStartE]
test al, al
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
je short loc_43cf0c
sub eax, edx
cmp eax, 0BB8h
jb short loc_43cf2e
cmp eax, 02AF8h
jmp short loc_43cf13
loc_43cf0c:
sub eax, edx
cmp eax, 01F40h
loc_43cf13:
jae short loc_43cf2e
mov eax, dword ptr ds:[_ZN7CDarkel13pStartMessageE]
test eax, eax
je short loc_43cf2e
push 0
push 0BB8h
push eax
call near ptr _ZN9CMessages13AddBigMessageEPtjt
add esp, 0Ch
loc_43cf2e:
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
push 0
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
push 0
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
push 0
push 0
push 0
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
add esp, 4
push 4
lea edx, [esp + 010h]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
add esp, 4
push 0Ch
fmul dword ptr ds:[unk_859524]
push 0Ch
push ecx
xor ecx, ecx
mov cl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fmul dword ptr ds:[unk_859518]
fstp dword ptr [esp]
push ecx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
add esp, 8
push 1
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 0Ch]
fild dword ptr ds:[unk_c17048]
add esp, 0Ch
push 0Ch
push 0Ch
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[unk_859518]
fmul st(0), st(1)
fxch st(1)
fmul dword ptr ds:[g_blendDist_]
xor edx, edx
mov dl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
faddp st(1), st(0)
push ecx
fstp dword ptr [esp]
push edx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
add esp, 8
push 1
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 010h]
mov eax, dword ptr ds:[unk_b7cf28]
add esp, 0Ch
test eax, eax
je short loc_43d095
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_858c90]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fadd st(0), st(1)
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fadd dword ptr [esp + 4]
fstp dword ptr [esp + 4]
loc_43d095:
mov eax, dword ptr ds:[_ZN7CDarkel9TimeLimitE]
test eax, eax
jl near ptr loc_43d12d
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr ds:[_ZN7CDarkel17TimeOfFrenzyStartE]
sub eax, edx
add eax, ecx
push esi
xor edx, edx
mov esi, eax
mov ecx, 0EA60h
div ecx
mov ecx, eax
mov eax, 010624DD3h
mul edx
shr edx, 6
push edx
push ecx
push offset aD02d
push offset gString
call near ptr sprintf
push offset gGxtString
push offset gString
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 018h
cmp esi, 0FA0h
pop esi
ja short loc_43d0ff
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 1
je short loc_43d12d
loc_43d0ff:
fild dword ptr ds:[unk_c17044]
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
fld dword ptr ds:[unk_859520]
push offset gGxtString
push edx
fmul st(0), st(1)
push ecx
fmul dword ptr ds:[unk_85950c]
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_43d12d:
mov eax, dword ptr ds:[_ZN7CDarkel11KillsNeededE]
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and ecx, eax
push ecx
push offset aD
push offset gString
call near ptr sprintf
push offset gGxtString
push offset gString
call near ptr _Z14AsciiToGxtCharPKcPc
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
mov edx, dword ptr [esp + 018h]
add esp, 014h
fmul st(0), st(1)
push offset gGxtString
push edx
push ecx
fmul dword ptr ds:[unk_85950c]
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
add esp, 010h
ret
loc_43d190:
mov al, byte ptr ds:[_ZN7CDarkel25bStandardSoundAndMessagesE]
test al, al
je short loc_43d1ca
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub eax, dword ptr ds:[_ZN7CDarkel17TimeOfFrenzyStartE]
cmp eax, 01388h
jae short loc_43d1ca
push 0
push 0BB8h
push offset aKillpa
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages13AddBigMessageEPtjt
add esp, 0Ch
loc_43d1ca:
add esp, 010h
ret
mov edi, edi
loc_43d1d0:
dd offset loc_43cee8
dd offset loc_43d190
dd offset loc_43d1ca
dd offset loc_43cee8
.text ends
end
