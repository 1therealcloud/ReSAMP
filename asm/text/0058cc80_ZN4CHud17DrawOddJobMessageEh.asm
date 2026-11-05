.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _?StyledText6_TimeOnScreen:byte
extern _?StyledText_2:byte
extern _?StyledText_4:byte
extern _?StyledText_5:byte
extern _?StyledText_6:byte
extern _?StyledText_7:byte
extern _?TimeForNextStyledText6:byte
extern _ZN11CHudColours7GetRGBAEh:near
extern _ZN11CTheScripts26bDrawOddJobTitleBeforeFadeE:byte
extern _ZN5CFont10SetJustifyEh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont21PrintStringFromBottomEffPt:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern fZero:byte
extern unk_858a10:byte
extern unk_858a4c:byte
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b58:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_858ca0:byte
extern unk_858ca4:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859990:byte
extern unk_859bb4:byte
extern unk_85f0a0:byte
extern unk_865374:byte
extern unk_866c40:byte
extern unk_866c44:byte
extern unk_866c48:byte
extern unk_baa39c:byte
extern unk_bab1e0:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud17DrawOddJobMessageEh
public loc_58cda1
public loc_58cea6
public loc_58cfa8
public loc_58cfe4
public loc_58cff0
public loc_58d02b
public loc_58d043
public loc_58d077
public loc_58d08c
public loc_58d0a3
public loc_58d0dd
public loc_58d0fe
public loc_58d12a
public loc_58d222
public loc_58d224
.text segment byte public use32 'CODE'
_ZN4CHud17DrawOddJobMessageEh:
mov al, byte ptr ds:[_ZN11CTheScripts26bDrawOddJobTitleBeforeFadeE]
push ebx
mov bl, byte ptr [esp + 8]
db 03Ah,0D8h ; cmp bl, al
jne near ptr loc_58cda1
mov al, byte ptr ds:[_?StyledText_2]
test al, al
jne near ptr loc_58cda1
mov al, byte ptr ds:[_?StyledText_5]
test al, al
je near ptr loc_58cda1
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
push 0
call near ptr _ZN5CFont10SetJustifyEh
fild dword ptr ds:[unk_c17048]
add esp, 4
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c48]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858cc8]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
push 1
call near ptr _ZN5CFont15SetProportionalEh
fild dword ptr ds:[unk_c17044]
add esp, 0Ch
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858a4c]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 2
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
add esp, 4
push 6
lea ecx, [esp + 0Ch]
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
cdq
fmul dword ptr ds:[unk_859524]
add esp, 4
sub eax, edx
fmul dword ptr ds:[unk_865374]
push offset _?StyledText_5
sub esp, 8
sar eax, 1
fstp dword ptr [esp + 4]
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fstp dword ptr [esp]
call near ptr _ZN5CFont21PrintStringFromBottomEffPt
add esp, 0Ch
loc_58cda1:
test bl, bl
pop ebx
db 0Fh,084h,078h,04h,00h,00h ; je 0x58d222
mov al, byte ptr ds:[_?StyledText_7]
test al, al
je near ptr loc_58cea6
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
push 0
call near ptr _ZN5CFont10SetJustifyEh
fild dword ptr ds:[unk_c17048]
add esp, 4
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859bb4]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
push 1
call near ptr _ZN5CFont15SetProportionalEh
fild dword ptr ds:[unk_c17044]
add esp, 0Ch
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858b58]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 3
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
add esp, 4
push 3
lea ecx, [esp + 8]
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
cdq
fmul dword ptr ds:[unk_859524]
add esp, 4
sub eax, edx
fmul dword ptr ds:[unk_858b34]
push offset _?StyledText_7
sub esp, 8
sar eax, 1
fstp dword ptr [esp + 4]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_58cea6:
mov al, byte ptr ds:[_?StyledText_4]
test al, al
je near ptr loc_58cfa8
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
push 0
call near ptr _ZN5CFont10SetJustifyEh
fild dword ptr ds:[unk_c17048]
add esp, 4
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c48]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858cc8]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
push 1
call near ptr _ZN5CFont15SetProportionalEh
fild dword ptr ds:[unk_c17044]
add esp, 0Ch
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858b58]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 2
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
add esp, 4
push 6
lea ecx, [esp + 8]
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
cdq
fmul dword ptr ds:[unk_859524]
add esp, 4
sub eax, edx
fmul dword ptr ds:[unk_859990]
push offset _?StyledText_4
sub esp, 8
sar eax, 1
fstp dword ptr [esp + 4]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_58cfa8:
fld dword ptr ds:[_?TimeForNextStyledText6]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_58cff0
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_58cfe4
fadd dword ptr ds:[unk_858c54]
loc_58cfe4:
fsubr dword ptr ds:[_?TimeForNextStyledText6]
fstp dword ptr ds:[_?TimeForNextStyledText6]
loc_58cff0:
mov al, byte ptr ds:[_?StyledText_6]
test al, al
db 0Fh,084h,025h,02h,00h,00h ; je 0x58d222
fld dword ptr ds:[_?TimeForNextStyledText6]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
db 0Fh,08Ah,0Eh,02h,00h,00h ; jp 0x58d222
movsx eax, word ptr ds:[unk_bab1e0]
cmp eax, 3
db 0Fh,087h,06h,01h,00h,00h ; ja 0x58d12a
db 0FFh,024h,085h,024h,0D2h,058h,00h ; jmp dword ptr [eax*4 + 0x58d224]
loc_58d02b:
mov dword ptr ds:[unk_baa39c], 043BE0000h
mov word ptr ds:[unk_bab1e0], 1
jmp near ptr loc_58d12a
loc_58d043:
fld dword ptr ds:[unk_baa39c]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jne short loc_58d08c
fld dword ptr ds:[unk_baa39c]
fmul dword ptr ds:[unk_85f0a0]
fcom dword ptr ds:[unk_858a10]
fnstsw ax
test ah, 041h
jne short loc_58d077
fstp st(0)
fld dword ptr ds:[unk_858a10]
loc_58d077:
fld dword ptr ds:[unk_baa39c]
fsub st(0), st(1)
fstp dword ptr ds:[unk_baa39c]
fstp st(0)
jmp near ptr loc_58d12a
loc_58d08c:
mov word ptr ds:[unk_bab1e0], 2
mov word ptr ds:[_?StyledText6_TimeOnScreen], 0
jmp near ptr loc_58d12a
loc_58d0a3:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov cx, word ptr ds:[_?StyledText6_TimeOnScreen]
add cx, ax
cmp cx, 05DCh
mov word ptr ds:[_?StyledText6_TimeOnScreen], cx
jle short loc_58d12a
mov word ptr ds:[unk_bab1e0], 3
jmp short loc_58d12a
loc_58d0dd:
fld dword ptr ds:[unk_baa39c]
fmul dword ptr ds:[unk_858cc4]
fcom dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 5
jp short loc_58d0fe
fstp st(0)
fld dword ptr ds:[unk_858ca4]
loc_58d0fe:
fsubr dword ptr ds:[unk_baa39c]
fst dword ptr ds:[unk_baa39c]
fcomp dword ptr ds:[unk_866c44]
fnstsw ax
test ah, 5
jp short loc_58d12a
mov word ptr ds:[unk_bab1e0], 0
mov dword ptr ds:[_?TimeForNextStyledText6], 0459C4000h
loc_58d12a:
mov al, byte ptr ds:[_?StyledText_2]
test al, al
jne near ptr loc_58d222
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_866c48]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858cc8]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
push 0
call near ptr _ZN5CFont14SetOrientationEh
push 1
call near ptr _ZN5CFont15SetProportionalEh
fild dword ptr ds:[unk_c17044]
add esp, 0Ch
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_858b58]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
push 2
call near ptr _ZN5CFont12SetFontStyleEh
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 0Ch
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 014h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
add esp, 4
push 4
lea ecx, [esp + 8]
push ecx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours7GetRGBAEh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
mov eax, dword ptr ds:[unk_c17044]
cdq
fmul dword ptr ds:[unk_859524]
add esp, 4
sub eax, edx
fmul dword ptr ds:[unk_866c40]
push offset _?StyledText_6
sub esp, 8
sar eax, 1
fstp dword ptr [esp + 4]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_58d222:
ret
db 090h
loc_58d224:
dd offset loc_58d02b
db 043h,0D0h,058h,00h,0A3h,0D0h,058h,00h,0DDh,0D0h,058h,00h,090h,090h,090h,090h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
