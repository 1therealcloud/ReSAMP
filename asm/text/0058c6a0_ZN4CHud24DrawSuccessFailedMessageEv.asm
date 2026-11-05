.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _?StyledText_3:byte
extern _?StyledText_4:byte
extern _?StyledText_6:byte
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN4CHud12m_BigMessageE:byte
extern _ZN5CFont10SetJustifyEh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14GetNumberLinesEffPt:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern fZero:byte
extern sniperZoomValue:byte
extern unk_85862c:byte
extern unk_858b38:byte
extern unk_858b48:byte
extern unk_858bb0:byte
extern unk_858c24:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858fe8:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_866c28:byte
extern unk_866c30:byte
extern unk_866c38:byte
extern unk_baa3a4:byte
extern unk_baa3c0:byte
extern unk_baa3dc:byte
extern unk_bab218:byte
extern unk_bab21c:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud24DrawSuccessFailedMessageEv
public loc_58c6e0
public loc_58c7d5
public loc_58c7db
public loc_58c806
public loc_58c83d
public loc_58c94f
public loc_58c98f
public loc_58c9db
public loc_58c9ed
public loc_58ca11
public loc_58ca3b
.text segment byte public use32 'CODE'
_ZN4CHud24DrawSuccessFailedMessageEv:
push ecx
test byte ptr ds:[unk_bab21c], 1
mov ecx, dword ptr ds:[unk_c17048]
jne short loc_58c6e0
or dword ptr ds:[unk_bab21c], 1
mov eax, ecx
cdq
sub eax, edx
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
fsubp st(1), st(0)
fstp dword ptr ds:[unk_bab218]
loc_58c6e0:
mov al, byte ptr ds:[_ZN4CHud12m_BigMessageE]
test al, al
je near ptr loc_58ca3b
fld dword ptr ds:[unk_baa3dc]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp near ptr loc_58c83d
mov al, byte ptr ds:[_?StyledText_4]
test al, al
mov dword ptr ds:[unk_baa3c0], 0C2700000h
mov dword ptr ds:[unk_baa3dc], 03F800000h
mov dword ptr ds:[unk_baa3a4], 0
jne near ptr loc_58c806
mov al, byte ptr ds:[_?StyledText_6]
test al, al
jne near ptr loc_58c806
mov al, byte ptr ds:[_?StyledText_3]
test al, al
jne near ptr loc_58c7db
mov eax, ecx
cdq
sub eax, edx
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
mov eax, dword ptr ds:[unk_c17044]
fild dword ptr ds:[unk_c17048]
cdq
sub eax, edx
push offset _ZN4CHud12m_BigMessageE
fmul dword ptr ds:[unk_859524]
sub esp, 8
sar eax, 1
fmul dword ptr ds:[unk_85862c]
mov dword ptr [esp + 0Ch], eax
fsubp st(1), st(0)
fstp dword ptr [esp + 4]
fild dword ptr [esp + 0Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont14GetNumberLinesEffPt
add esp, 0Ch
db 066h,03Dh,01h,00h ; cmp ax, 1
jle short loc_58c7d5
mov eax, dword ptr ds:[unk_c17048]
fild dword ptr ds:[unk_c17048]
cdq
sub eax, edx
fmul dword ptr ds:[unk_859524]
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fld st(1)
fmul dword ptr ds:[unk_85862c]
fsubp st(1), st(0)
fxch st(1)
fmul dword ptr ds:[unk_858b48]
fsubp st(1), st(0)
fstp dword ptr ds:[unk_bab218]
pop ecx
ret
loc_58c7d5:
mov ecx, dword ptr ds:[unk_c17048]
loc_58c7db:
mov eax, ecx
cdq
sub eax, edx
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_85862c]
fsubp st(1), st(0)
fstp dword ptr ds:[unk_bab218]
pop ecx
ret
loc_58c806:
fild dword ptr ds:[unk_c17048]
mov eax, ecx
cdq
sub eax, edx
fmul dword ptr ds:[unk_859524]
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
fld st(1)
fmul dword ptr ds:[unk_85862c]
fsubp st(1), st(0)
fxch st(1)
fmul dword ptr ds:[unk_858fe8]
faddp st(1), st(0)
fstp dword ptr ds:[unk_bab218]
pop ecx
ret
loc_58c83d:
push esi
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul qword ptr ds:[unk_866c38]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul qword ptr ds:[unk_866c30]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
call near ptr _ZN5CFont10SetJustifyEh
push 0
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17044]
add esp, 010h
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_866c28]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 3
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont7SetEdgeEa
fld dword ptr ds:[unk_baa3a4]
add esp, 0Ch
call near ptr __ftol2
lea ecx, [esp + 4]
push eax
push 0
push 0
push 0
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
fld dword ptr ds:[unk_baa3a4]
add esp, 4
call near ptr __ftol2
lea ecx, [esp + 4]
push eax
push 6
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
mov esi, dword ptr ds:[unk_c17044]
lea eax, [esi - 014h]
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
add esp, 4
fcomp dword ptr ds:[unk_baa3c0]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_58c98f
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_58c94f
fadd dword ptr ds:[unk_858c54]
loc_58c94f:
fmul dword ptr ds:[unk_858c24]
fld dword ptr ds:[unk_baa3c0]
fadd st(0), st(1)
fstp dword ptr ds:[unk_baa3c0]
fadd dword ptr ds:[unk_baa3a4]
fst dword ptr ds:[unk_baa3a4]
fcomp dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne near ptr loc_58ca11
mov dword ptr ds:[unk_baa3a4], 0437F0000h
jmp near ptr loc_58ca11
loc_58c98f:
fadd dword ptr ds:[unk_baa3dc]
fst dword ptr ds:[unk_baa3dc]
fcomp dword ptr ds:[unk_858bb0]
fnstsw ax
test ah, 1
jne short loc_58c9ed
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov dword ptr ds:[unk_baa3dc], 042F00000h
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_58c9db
fadd dword ptr ds:[unk_858c54]
loc_58c9db:
fmul dword ptr ds:[unk_858c24]
fsubr dword ptr ds:[unk_baa3a4]
fstp dword ptr ds:[unk_baa3a4]
loc_58c9ed:
fld dword ptr ds:[unk_baa3a4]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_58ca11
mov dword ptr ds:[unk_baa3a4], 0
mov byte ptr ds:[_ZN4CHud12m_BigMessageE], 0
loc_58ca11:
mov ecx, dword ptr ds:[unk_bab218]
mov eax, esi
cdq
sub eax, edx
sar eax, 1
push offset _ZN4CHud12m_BigMessageE
mov dword ptr [esp + 8], eax
fild dword ptr [esp + 8]
push ecx
push ecx
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
pop esi
pop ecx
ret
loc_58ca3b:
mov dword ptr ds:[unk_baa3dc], 0
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
