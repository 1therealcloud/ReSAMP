.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern HudColour:byte
extern _Z14AsciiToGxtCharPKcPc:near
extern _Z16FindPlayerWantedi:near
extern _ZN11CHudColours6GetRGBEhh:near
extern _ZN4CHud20GetYPosBasedOnHealthEhfa:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern __ftol2:near
extern fWantedStarHeight:byte
extern fWantedStarWidth:byte
extern fWantedStarY:byte
extern fZero:byte
extern sniperZoomValue:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c98:byte
extern unk_858cb0:byte
extern unk_858ccc:byte
extern unk_858cdc:byte
extern unk_858f08:byte
extern unk_859008:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859948:byte
extern unk_859aa4:byte
extern unk_863210:byte
extern unk_866bb4:byte
extern unk_b7cee7:byte
extern unk_baa414:byte
extern unk_baa418:byte
extern unk_baa41c:byte
extern unk_baa420:byte
extern unk_bab228:byte
extern unk_bab244:byte
extern unk_bab245:byte
extern unk_bab246:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud10DrawWantedEv
public loc_58da0b
public loc_58da54
public loc_58da56
public loc_58da66
public loc_58daa0
public loc_58daa4
public loc_58dab6
public loc_58dade
public loc_58daf7
public loc_58db30
public loc_58db45
public loc_58db57
public loc_58dbb1
public loc_58dbeb
public loc_58dbef
public loc_58dc01
public loc_58dc29
public loc_58dc42
public loc_58dc6b
public loc_58dc80
public loc_58dc87
public loc_58dd26
public loc_58dd32
public loc_58dd40
public loc_58ddc7
public loc_58de47
public loc_58de5d
public loc_58df16
public loc_58dfd3
public loc_58dfdb
public loc_58e009
.text segment byte public use32 'CODE'
_ZN4CHud10DrawWantedEv:
sub esp, 04Ch
push ebx
push ebp
push esi
push edi
push -1
call near ptr _Z16FindPlayerWantedi
mov ebp, dword ptr [eax + 02Ch]
push -1
call near ptr _Z16FindPlayerWantedi
fld dword ptr ds:[sniperZoomValue]
mov eax, dword ptr [eax + 030h]
mov ebx, dword ptr ds:[unk_baa41c]
mov edi, dword ptr ds:[unk_baa418]
mov esi, dword ptr ds:[unk_baa414]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr ds:[unk_baa420]
add esp, 8
cmp eax, ebp
mov dword ptr [esp + 018h], ebx
je near ptr loc_58db57
mov eax, esi
sub eax, 0
je short loc_58da54
dec eax
je short loc_58da56
sub eax, 2
je short loc_58da56
test esi, esi
je near ptr loc_58daf7
cmp esi, 5
je near ptr loc_58daf7
loc_58da0b:
mov eax, esi
dec eax
je near ptr loc_58dab6
dec eax
je short loc_58da66
dec eax
jne near ptr loc_58dade
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58daa4
xor edi, edi
xor esi, esi
jmp short loc_58daa0
loc_58da54:
xor edi, edi
loc_58da56:
mov ebx, 5
mov esi, 2
mov dword ptr [esp + 018h], ebx
jmp short loc_58da0b
loc_58da66:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58daa4
mov edi, 03E8h
mov esi, 1
loc_58daa0:
mov dword ptr [esp + 010h], edi
loc_58daa4:
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_58dade
loc_58dab6:
fstp st(0)
mov edi, 03E8h
fld dword ptr ds:[sniperZoomValue]
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58dade
mov esi, 3
mov edi, 0BB8h
loc_58dade:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add ebx, eax
loc_58daf7:
fcom dword ptr ds:[fZero]
mov dword ptr ds:[unk_baa414], esi
mov dword ptr ds:[unk_baa41c], ebx
mov dword ptr ds:[unk_baa418], edi
fnstsw ax
test ah, 5
jp short loc_58db30
fstp st(0)
mov dword ptr ds:[unk_baa420], ebp
fld dword ptr ds:[fZero]
mov byte ptr ds:[unk_bab228], 0
jmp near ptr loc_58dc87
loc_58db30:
fcom dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_58db45
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_58db45:
mov dword ptr ds:[unk_baa420], ebp
mov byte ptr ds:[unk_bab228], 0
jmp near ptr loc_58dc87
loc_58db57:
test esi, esi
je near ptr loc_58dc42
cmp esi, 5
je near ptr loc_58dc42
mov eax, esi
dec eax
je near ptr loc_58dc01
dec eax
je short loc_58dbb1
dec eax
jne near ptr loc_58dc29
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_859948]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_58dbef
xor edi, edi
xor esi, esi
jmp short loc_58dbeb
loc_58dbb1:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add edi, eax
mov dword ptr [esp + 010h], edi
fild dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858c4c]
fnstsw ax
test ah, 041h
jne short loc_58dbef
mov edi, 03E8h
mov esi, 1
loc_58dbeb:
mov dword ptr [esp + 010h], edi
loc_58dbef:
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr ds:[sniperZoomValue]
jmp short loc_58dc29
loc_58dc01:
fstp st(0)
mov edi, 03E8h
fld dword ptr ds:[sniperZoomValue]
fild dword ptr [esp + 018h]
fcomp dword ptr ds:[unk_859aa4]
fnstsw ax
test ah, 041h
jne short loc_58dc29
mov esi, 3
mov edi, 0BB8h
loc_58dc29:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
add ebx, eax
loc_58dc42:
fcom dword ptr ds:[fZero]
mov dword ptr ds:[unk_baa414], esi
mov dword ptr ds:[unk_baa41c], ebx
mov dword ptr ds:[unk_baa418], edi
fnstsw ax
test ah, 5
jp short loc_58dc6b
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_58dc80
loc_58dc6b:
fcom dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 041h
jne short loc_58dc80
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_58dc80:
mov byte ptr ds:[unk_bab228], 1
loc_58dc87:
test esi, esi
fstp dword ptr [esp + 018h]
je near ptr loc_58e009
push 0
push 0
call near ptr _ZN5CFont13SetBackgroundEhh
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[fWantedStarHeight]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fWantedStarWidth]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
push 2
call near ptr _ZN5CFont14SetOrientationEh
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 0
call near ptr _ZN5CFont12SetFontStyleEh
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 060h]
push edx
mov byte ptr [esp + 064h], 05Dh
mov byte ptr [esp + 065h], 0
call near ptr _Z14AsciiToGxtCharPKcPc
fild dword ptr ds:[unk_c17044]
fld dword ptr ds:[unk_859520]
add esp, 01Ch
test ebp, ebp
fmul st(0), st(1)
fmul dword ptr ds:[unk_863210]
fsubr st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
jle short loc_58dd26
mov al, byte ptr ds:[unk_bab228]
test al, al
jne short loc_58dd32
loc_58dd26:
mov eax, dword ptr [esp + 01Ch]
test eax, eax
jle near ptr loc_58e009
loc_58dd32:
fld dword ptr [esp + 018h]
xor edi, edi
call near ptr __ftol2
mov bl, al
nop
loc_58dd40:
push 1
call near ptr _ZN5CFont7SetEdgeEa
add esp, 4
push ebx
push 0
push 0
push 0
lea ecx, [esp + 034h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[fWantedStarHeight]
fstp dword ptr [esp]
fild dword ptr ds:[unk_c17044]
push ecx
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fWantedStarWidth]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
add esp, 8
cmp ebp, edi
jle near ptr loc_58de5d
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, dword ptr [eax + 0Ch]
add ecx, 07D0h
add esp, 4
cmp esi, ecx
ja short loc_58ddc7
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 4
je near ptr loc_58de5d
loc_58ddc7:
push ebx
push 6
lea edx, [esp + 030h]
push edx
mov ecx, offset HudColour
call near ptr _ZN11CHudColours6GetRGBEhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
fmul dword ptr ds:[unk_859524]
fld dword ptr ds:[fWantedStarY]
fmul st(0), st(1)
movzx edx, byte ptr [ecx + unk_b7cee7]
mov dword ptr [esp + 024h], edx
fstp dword ptr [esp + 018h]
add esp, 4
fild dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_866bb4]
fnstsw ax
test ah, 5
jp short loc_58de47
fmul dword ptr ds:[unk_858ccc]
mov edx, dword ptr [esp + 010h]
lea eax, [esp + 034h]
push eax
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 018h]
push ecx
push edx
jmp near ptr loc_58dfd3
loc_58de47:
mov ecx, dword ptr [esp + 014h]
fstp st(0)
mov edx, dword ptr [esp + 010h]
lea eax, [esp + 034h]
push eax
push ecx
push edx
jmp near ptr loc_58dfd3
loc_58de5d:
cmp dword ptr [esp + 01Ch], edi
jle near ptr loc_58df16
test byte ptr ds:[_ZN6CTimer14m_FrameCounterE], 4
je near ptr loc_58df16
movzx eax, byte ptr ds:[unk_bab246]
mov dword ptr [esp + 020h], eax
push ebx
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c98]
call near ptr __ftol2
movzx ecx, byte ptr ds:[unk_bab245]
mov dword ptr [esp + 024h], ecx
fild dword ptr [esp + 024h]
push eax
fmul dword ptr ds:[unk_858c98]
call near ptr __ftol2
movzx edx, byte ptr ds:[unk_bab244]
mov dword ptr [esp + 028h], edx
fild dword ptr [esp + 028h]
push eax
fmul dword ptr ds:[unk_858c98]
call near ptr __ftol2
lea ecx, [esp + 038h]
push eax
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
add esp, 4
lea ecx, [esp + 034h]
fmul dword ptr ds:[unk_859524]
xor edx, edx
mov dl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push ecx
fmul dword ptr ds:[fWantedStarY]
push 0Ch
push ecx
fstp dword ptr [esp]
push edx
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fstp dword ptr [esp + 8]
mov eax, dword ptr [esp + 020h]
add esp, 8
push eax
jmp near ptr loc_58dfd3
loc_58df16:
cmp ebp, edi
jg near ptr loc_58dfdb
push 0
call near ptr _ZN5CFont7SetEdgeEa
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858cb0]
add esp, 4
call near ptr __ftol2
lea ecx, [esp + 030h]
push eax
push 0
push 0
push 0
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont8SetColorE5CRGBA
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[fWantedStarHeight]
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [esp]
push ecx
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[fWantedStarWidth]
fmul dword ptr ds:[unk_858f08]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
fild dword ptr ds:[unk_c17048]
add esp, 8
xor eax, eax
mov al, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
fmul dword ptr ds:[unk_859524]
lea edx, [esp + 034h]
push edx
push 0Ch
fstp dword ptr [esp + 01Ch]
push ecx
fld dword ptr [esp + 020h]
fmul dword ptr ds:[fWantedStarY]
fstp dword ptr [esp]
push eax
call near ptr _ZN4CHud20GetYPosBasedOnHealthEhfa
fld dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
db 0DCh,0C0h ; fadd st(0), st(0)
add esp, 8
fsubp st(1), st(0)
fstp dword ptr [esp]
push ecx
loc_58dfd3:
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_58dfdb:
fild dword ptr ds:[unk_c17044]
inc edi
cmp edi, 6
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_859008]
fsubr dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
jl near ptr loc_58dd40
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 4
loc_58e009:
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
