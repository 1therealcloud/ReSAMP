.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ScriptParams:byte
extern _ZN11CTheScripts21DrawDebugAngledSquareEffffffff:near
extern _ZN11CTheScripts28HighlightImportantAngledAreaEjfffffffff:near
extern _ZN11CTheScripts7DbgFlagE:byte
extern _ZN14CRunningScript17CollectParametersEs:near
extern _ZN14CRunningScript17UpdateCompareFlagEh:near
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_44e480:near
extern unk_858b8c:byte
extern unk_858fe4:byte
extern unk_a43c7c:byte
extern unk_a43c80:byte
extern unk_a43c84:byte
extern unk_a43c88:byte
extern unk_a43c8c:byte
extern unk_a43c90:byte
extern unk_a43c94:byte
extern unk_a43c98:byte
public sub_4883f0
public loc_488414
public loc_48843b
public loc_488452
public loc_488454
public loc_4884af
public loc_4884bd
public loc_4884cb
public loc_488500
public loc_488513
public loc_488520
public loc_488533
public loc_4885e7
public loc_4885ea
public loc_488634
public loc_48864e
public loc_4886cd
public loc_4886d4
public loc_4886d6
public loc_488716
public loc_48871b
public loc_48873d
public loc_488772
.text segment byte public use32 'CODE'
sub_4883f0:
mov eax, dword ptr [esp + 4]
sub esp, 068h
cmp eax, 08E4h
push ebx
push ebp
push esi
push edi
mov esi, ecx
je short loc_48843b
xor bl, bl
push 7
mov byte ptr [esp + 080h], bl
call near ptr _ZN14CRunningScript17CollectParametersEs
loc_488414:
mov ecx, dword ptr ds:[ScriptParams]
mov edx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edi, dword ptr [edx + 4]
mov eax, ecx
sar eax, 8
cmp byte ptr [eax + edi*1], cl
jne short loc_488452
mov ecx, dword ptr [edx]
imul eax, eax, 019Ch
add eax, ecx
mov edi, eax
jmp short loc_488454
loc_48843b:
push 9
mov ecx, esi
mov byte ptr [esp + 080h], 1
call near ptr _ZN14CRunningScript17CollectParametersEs
mov bl, byte ptr [esp + 07Ch]
jmp short loc_488414
loc_488452:
xor edi, edi
loc_488454:
test bl, bl
mov eax, dword ptr ds:[unk_a43c7c]
mov ecx, dword ptr ds:[unk_a43c80]
mov edx, dword ptr ds:[unk_a43c84]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr ds:[unk_a43c88]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr ds:[unk_a43c8c]
je short loc_4884bd
mov dword ptr [esp + 024h], edx
mov edx, dword ptr ds:[unk_a43c90]
fld dword ptr [esp + 024h]
mov dword ptr [esp + 020h], edx
fcomp dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], ecx
fnstsw ax
test ah, 041h
jne short loc_4884af
fld dword ptr [esp + 024h]
mov eax, edx
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 024h], eax
loc_4884af:
mov ecx, dword ptr ds:[unk_a43c94]
mov ebp, dword ptr ds:[unk_a43c98]
jmp short loc_4884cb
loc_4884bd:
mov ebp, dword ptr ds:[unk_a43c90]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 018h], eax
loc_4884cb:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [esp + 014h]
push eax
push ecx
push edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fadd dword ptr ds:[unk_858fe4]
add esp, 010h
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_488513
mov edi, edi
loc_488500:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_488500
loc_488513:
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_488533
loc_488520:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
je short loc_488520
loc_488533:
fld st(0)
fsin
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 044h]
fxch st(1)
fcos
fmul dword ptr [esp + 028h]
fchs
fst dword ptr [esp + 02Ch]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 048h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 034h]
mov eax, dword ptr [esp + 058h]
fsub dword ptr [esp + 014h]
mov dword ptr [esp + 068h], eax
fst dword ptr [esp + 03Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 010h]
fst dword ptr [esp + 040h]
fxch st(1)
fstp dword ptr [esp + 05Ch]
fstp dword ptr [esp + 060h]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 058h]
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(0)
fsqrt
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 040h]
fmul dword ptr [esp + 040h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 03Ch]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 03Ch]
je short loc_4885e7
add eax, 030h
jmp short loc_4885ea
loc_4885e7:
lea eax, [edi + 4]
loc_4885ea:
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 06Ch], ecx
fld dword ptr [esp + 06Ch]
fsub dword ptr [esp + 014h]
mov dword ptr [esp + 070h], edx
mov dword ptr [esp + 074h], eax
mov byte ptr [esp + 02Ch], 0
fstp dword ptr [esp + 04Ch]
fld dword ptr [esp + 070h]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 050h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_488634
fstp st(0)
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_48864e
loc_488634:
fsqrt
fdivr dword ptr ds:[fOne]
fst dword ptr [esp + 030h]
fmulp st(1), st(0)
fld dword ptr [esp + 030h]
fmul dword ptr [esp + 058h]
fstp dword ptr [esp + 068h]
loc_48864e:
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 068h]
fld dword ptr [esp + 04Ch]
fmul st(0), st(2)
faddp st(1), st(0)
fstp st(1)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_4886d4
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jp short loc_4886d6
lea ecx, [esp + 05Ch]
call near ptr sub_44e480
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 060h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 05Ch]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_4886d4
fcomp dword ptr [esp + 03Ch]
fnstsw ax
test ah, 041h
jp short loc_4886d6
test bl, bl
je short loc_4886cd
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 1
jne short loc_4886d6
fld dword ptr [esp + 074h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_4886d6
loc_4886cd:
mov byte ptr [esp + 02Ch], 1
jmp short loc_4886d6
loc_4886d4:
fstp st(0)
loc_4886d6:
mov ecx, dword ptr [esp + 02Ch]
push ecx
mov ecx, esi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
mov edi, dword ptr [esp + 044h]
mov ebx, dword ptr [esp + 034h]
test ebp, ebp
mov ebp, dword ptr [esp + 048h]
je short loc_48873d
mov al, byte ptr [esp + 07Ch]
mov edx, dword ptr [esp + 028h]
test al, al
mov eax, dword ptr [esp + 018h]
je short loc_488716
fld dword ptr [esp + 020h]
push ecx
fadd dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
jmp short loc_48871b
loc_488716:
push 0C2C80000h
loc_48871b:
mov ecx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 018h]
push ebx
push ebp
push edi
push eax
mov eax, dword ptr [esp + 02Ch]
push ecx
mov ecx, dword ptr [esi + 014h]
push edx
add ecx, esi
push eax
push ecx
call near ptr _ZN11CTheScripts28HighlightImportantAngledAreaEjfffffffff
add esp, 028h
loc_48873d:
mov al, byte ptr ds:[_ZN11CTheScripts7DbgFlagE]
test al, al
je short loc_488772
mov al, byte ptr [esp + 07Ch]
test al, al
jne short loc_488772
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
push edx
mov edx, dword ptr [esp + 014h]
push ebx
push ebp
push edi
push eax
mov eax, dword ptr [esp + 028h]
push ecx
push edx
push eax
call near ptr _ZN11CTheScripts21DrawDebugAngledSquareEffffffff
add esp, 020h
loc_488772:
pop edi
pop esi
pop ebp
pop ebx
add esp, 068h
ret 4
db 090h,090h,090h,090h
.text ends
end
