.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern TheText:byte
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CGarages14MessageEndTimeE:byte
extern _ZN8CGarages15MessageIDStringE:byte
extern _ZN8CGarages16MessageStartTimeE:byte
extern _ZN8CGarages21MessageNumberInStringE:byte
extern _ZN8CGarages22MessageNumberInString2E:byte
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern gGxtString:byte
extern unk_858b8c:byte
extern unk_858f80:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859990:byte
extern unk_859994:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN8CGarages13PrintMessagesEv
public loc_4478e0
public loc_44794a
public loc_447988
.text segment byte public use32 'CODE'
_ZN8CGarages13PrintMessagesEv:
push ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr ds:[_ZN8CGarages16MessageStartTimeE]
jb near ptr loc_447988
cmp eax, dword ptr ds:[_ZN8CGarages14MessageEndTimeE]
jae near ptr loc_447988
fild dword ptr ds:[unk_c17048]
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859994]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
add esp, 010h
fmul st(0), st(1)
fmul dword ptr ds:[unk_858f80]
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
call near ptr _ZN5CFont13SetCentreSizeEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
push 2
call near ptr _ZN5CFont12SetFontStyleEh
add esp, 0Ch
push 3
lea eax, [esp + 4]
push eax
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 8
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 010h]
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
mov eax, dword ptr ds:[_ZN8CGarages22MessageNumberInString2E]
add esp, 4
test eax, eax
mov ecx, offset TheText
push offset _ZN8CGarages15MessageIDStringE
jl short loc_4478e0
call near ptr _ZN5CText3GetEPKc
mov ecx, dword ptr ds:[_ZN8CGarages22MessageNumberInString2E]
mov edx, dword ptr ds:[_ZN8CGarages21MessageNumberInStringE]
push offset gGxtString
push -1
push -1
push -1
push -1
push ecx
push edx
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
cdq
fmul dword ptr ds:[unk_859524]
add esp, 020h
sub eax, edx
fmul dword ptr ds:[unk_859990]
push offset gGxtString
sub esp, 8
sar eax, 1
fstp dword ptr [esp + 4]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop ecx
ret
loc_4478e0:
mov eax, dword ptr ds:[_ZN8CGarages21MessageNumberInStringE]
test eax, eax
jl short loc_44794a
call near ptr _ZN5CText3GetEPKc
mov ecx, dword ptr ds:[_ZN8CGarages21MessageNumberInStringE]
push offset gGxtString
push -1
push -1
push -1
push -1
push -1
push ecx
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
cdq
fmul dword ptr ds:[unk_859524]
add esp, 020h
sub eax, edx
fmul dword ptr ds:[unk_859990]
push offset gGxtString
sub esp, 8
sar eax, 1
fstp dword ptr [esp + 4]
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop ecx
ret
loc_44794a:
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17048]
push eax
mov eax, dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859524]
cdq
sub eax, edx
fmul dword ptr ds:[unk_859990]
sub esp, 8
sar eax, 1
mov dword ptr [esp + 0Ch], eax
fstp dword ptr [esp + 4]
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop ecx
ret
loc_447988:
mov byte ptr ds:[_ZN8CGarages15MessageIDStringE], 0
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
