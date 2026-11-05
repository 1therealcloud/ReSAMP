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
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _twoPi:byte
extern fOne:byte
extern fZero:byte
extern sub_739de0:near
extern unk_858b8c:byte
extern unk_858fe4:byte
extern unk_a43c7c:byte
extern unk_a43c80:byte
extern unk_a43c84:byte
extern unk_a43c88:byte
extern unk_a43c8c:byte
extern unk_a43c90:byte
extern unk_a43c94:byte
public sub_488780
public loc_4887a0
public loc_488806
public loc_488814
public loc_48881d
public loc_48882b
public loc_488860
public loc_488873
public loc_488880
public loc_488893
public loc_488940
public loc_48899f
public loc_4889bb
public loc_488a18
public loc_488a34
public loc_488a86
public loc_488a8a
public loc_488a8c
public loc_488a97
public loc_488adb
public loc_488ae0
public loc_488b02
public loc_488b37
.text segment byte public use32 'CODE'
sub_488780:
sub esp, 05Ch
mov eax, dword ptr [esp + 060h]
push ebx
push ebp
push esi
xor bl, bl
cmp eax, 072Eh
push edi
mov esi, ecx
mov byte ptr [esp + 02Ch], bl
je short loc_488814
mov byte ptr [esp + 070h], bl
push 6
loc_4887a0:
mov ecx, esi
call near ptr _ZN14CRunningScript17CollectParametersEs
mov eax, dword ptr ds:[ScriptParams]
mov ecx, dword ptr ds:[unk_a43c7c]
mov edx, dword ptr ds:[unk_a43c80]
mov dword ptr [esp + 014h], eax
mov al, byte ptr [esp + 070h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr ds:[unk_a43c88]
test al, al
mov eax, dword ptr ds:[unk_a43c84]
je short loc_48881d
mov dword ptr [esp + 024h], edx
mov edx, dword ptr ds:[unk_a43c8c]
fld dword ptr [esp + 024h]
mov dword ptr [esp + 020h], edx
fcomp dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 018h], ecx
fnstsw ax
test ah, 041h
jne short loc_488806
fld dword ptr [esp + 024h]
mov eax, edx
fstp dword ptr [esp + 020h]
mov dword ptr [esp + 024h], eax
loc_488806:
mov ecx, dword ptr ds:[unk_a43c90]
mov ebp, dword ptr ds:[unk_a43c94]
jmp short loc_48882b
loc_488814:
mov byte ptr [esp + 070h], 1
push 8
jmp short loc_4887a0
loc_48881d:
mov ebp, dword ptr ds:[unk_a43c8c]
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 018h], eax
loc_48882b:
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
jp short loc_488873
mov edi, edi
loc_488860:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_488860
loc_488873:
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
jne short loc_488893
loc_488880:
fsub dword ptr ds:[_twoPi]
fcom dword ptr ds:[_twoPi]
fnstsw ax
test ah, 041h
je short loc_488880
loc_488893:
fld st(0)
xor edi, edi
fsin
fmul dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fadd st(0), st(1)
fstp dword ptr [esp + 040h]
fxch st(1)
fcos
fmul dword ptr [esp + 028h]
fchs
fst dword ptr [esp + 028h]
fadd dword ptr [esp + 018h]
fstp dword ptr [esp + 044h]
fadd dword ptr [esp + 014h]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 028h]
fld dword ptr [esp + 01Ch]
fsub dword ptr [esp + 014h]
fld dword ptr [esp + 018h]
fsub dword ptr [esp + 010h]
fld st(1)
fstp dword ptr [esp + 048h]
fst dword ptr [esp + 04Ch]
fld dword ptr [esp + 030h]
fsub dword ptr [esp + 014h]
fst dword ptr [esp + 038h]
fld dword ptr [esp + 028h]
fsub dword ptr [esp + 010h]
fst dword ptr [esp + 03Ch]
fxch st(1)
fstp dword ptr [esp + 050h]
fstp dword ptr [esp + 054h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 03Ch]
fmul dword ptr [esp + 03Ch]
fld dword ptr [esp + 038h]
fmul dword ptr [esp + 038h]
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp + 038h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_488940:
test bl, bl
jne near ptr loc_488a97
lea eax, [esp + 060h]
push eax
push edi
call near ptr sub_739de0
add esp, 8
test al, al
je near ptr loc_488a8c
fld dword ptr [esp + 060h]
fsub dword ptr [esp + 014h]
fstp dword ptr [esp + 058h]
fld dword ptr [esp + 064h]
fsub dword ptr [esp + 010h]
fstp dword ptr [esp + 05Ch]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 04Ch]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_48899f
mov dword ptr [esp + 048h], 03F800000h
jmp short loc_4889bb
loc_48899f:
fsqrt
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 048h]
fmul st(0), st(1)
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 04Ch]
fmul st(0), st(1)
fstp dword ptr [esp + 04Ch]
loc_4889bb:
fstp st(0)
fld dword ptr [esp + 05Ch]
fmul dword ptr [esp + 04Ch]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 048h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_488a8a
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jp near ptr loc_488a8c
fld dword ptr [esp + 054h]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 050h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_488a18
mov dword ptr [esp + 050h], 03F800000h
jmp short loc_488a34
loc_488a18:
fsqrt
fdivr dword ptr ds:[fOne]
fld dword ptr [esp + 050h]
fmul st(0), st(1)
fstp dword ptr [esp + 050h]
fld dword ptr [esp + 054h]
fmul st(0), st(1)
fstp dword ptr [esp + 054h]
loc_488a34:
fstp st(0)
fld dword ptr [esp + 05Ch]
fmul dword ptr [esp + 054h]
fld dword ptr [esp + 058h]
fmul dword ptr [esp + 050h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_488a8a
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 041h
jp short loc_488a8c
mov al, byte ptr [esp + 070h]
test al, al
je short loc_488a86
fld dword ptr [esp + 068h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 1
jne short loc_488a8c
fld dword ptr [esp + 068h]
fcomp dword ptr [esp + 020h]
fnstsw ax
test ah, 041h
jp short loc_488a8c
loc_488a86:
mov bl, 1
jmp short loc_488a8c
loc_488a8a:
fstp st(0)
loc_488a8c:
inc edi
cmp di, 064h
jb near ptr loc_488940
loc_488a97:
mov byte ptr [esp + 02Ch], bl
mov ecx, dword ptr [esp + 02Ch]
push ecx
mov ecx, esi
call near ptr _ZN14CRunningScript17UpdateCompareFlagEh
mov edi, dword ptr [esp + 040h]
mov ebx, dword ptr [esp + 030h]
test ebp, ebp
mov ebp, dword ptr [esp + 044h]
je short loc_488b02
mov al, byte ptr [esp + 070h]
mov edx, dword ptr [esp + 028h]
test al, al
mov eax, dword ptr [esp + 018h]
je short loc_488adb
fld dword ptr [esp + 020h]
push ecx
fadd dword ptr [esp + 028h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
jmp short loc_488ae0
loc_488adb:
push 0C2C80000h
loc_488ae0:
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
loc_488b02:
mov al, byte ptr ds:[_ZN11CTheScripts7DbgFlagE]
test al, al
je short loc_488b37
mov al, byte ptr [esp + 070h]
test al, al
jne short loc_488b37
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
loc_488b37:
pop edi
pop esi
pop ebp
pop ebx
add esp, 05Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
