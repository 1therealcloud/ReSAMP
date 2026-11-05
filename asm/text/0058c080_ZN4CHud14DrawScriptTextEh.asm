.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN11CTheScripts30DrawScriptSpritesAndRectanglesEh:near
extern _ZN5CFont10SetJustifyEh:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont13SetBackgroundEhh:near
extern _ZN5CFont13SetCentreSizeEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont18SetBackgroundColorE5CRGBA:near
extern _ZN5CFont21SetDropShadowPositionEa:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_:near
extern _ZN9CMessages31InsertPlayerControlKeysInStringEPc:near
extern unk_858b8c:byte
extern unk_85951c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_8652b0:byte
extern unk_a913ec:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN4CHud14DrawScriptTextEh
public loc_58c0a4
public loc_58c10f
public loc_58c11a
public loc_58c11c
public loc_58c191
public loc_58c19c
public loc_58c238
.text segment byte public use32 'CODE'
_ZN4CHud14DrawScriptTextEh:
sub esp, 0190h
push ebx
mov ebx, dword ptr [esp + 0198h]
push ebp
push esi
push edi
push ebx
call near ptr _ZN11CTheScripts30DrawScriptSpritesAndRectanglesEh
add esp, 4
mov esi, offset unk_a913ec
mov ebp, 060h
loc_58c0a4:
mov al, byte ptr [esi + 030h]
test al, al
lea edi, [esi + 030h]
je near ptr loc_58c238
cmp byte ptr [esi + 01Fh], bl
jne near ptr loc_58c238
fild dword ptr ds:[unk_c17048]
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr [esi]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr [esi - 4]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetScaleEf
mov eax, dword ptr [esi + 4]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
xor ecx, ecx
mov cl, byte ptr [esi + 8]
push ecx
call near ptr _ZN5CFont10SetJustifyEh
mov al, byte ptr [esi + 020h]
add esp, 010h
test al, al
je short loc_58c10f
push 2
jmp short loc_58c11c
loc_58c10f:
mov al, byte ptr [esi + 9]
test al, al
je short loc_58c11a
push 0
jmp short loc_58c11c
loc_58c11a:
push 1
loc_58c11c:
call near ptr _ZN5CFont14SetOrientationEh
fild dword ptr ds:[unk_c17044]
add esp, 4
push ecx
fmul dword ptr ds:[unk_859520]
fmul dword ptr [esi + 0Ch]
fstp dword ptr [esp]
call near ptr _ZN5CFont8SetWrapxEf
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr [esi + 010h]
fstp dword ptr [esp]
call near ptr _ZN5CFont13SetCentreSizeEf
xor edx, edx
mov dl, byte ptr [esi + 0Ah]
push 0
push edx
call near ptr _ZN5CFont13SetBackgroundEhh
mov eax, dword ptr [esi + 014h]
push eax
call near ptr _ZN5CFont18SetBackgroundColorE5CRGBA
xor ecx, ecx
mov cl, byte ptr [esi + 018h]
push ecx
call near ptr _ZN5CFont15SetProportionalEh
mov edx, dword ptr [esi + 019h]
push edx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
xor eax, eax
mov al, byte ptr [esi + 01Eh]
add esp, 018h
test al, al
je short loc_58c191
push eax
call near ptr _ZN5CFont7SetEdgeEa
jmp short loc_58c19c
loc_58c191:
xor eax, eax
mov al, byte ptr [esi + 01Dh]
push eax
call near ptr _ZN5CFont21SetDropShadowPositionEa
loc_58c19c:
xor ecx, ecx
mov cl, byte ptr [esi + 024h]
add esp, 4
push ecx
call near ptr _ZN5CFont12SetFontStyleEh
add esp, 4
push edi
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov ecx, dword ptr [esi + 03Ch]
lea edx, [esp + 010h]
push edx
mov edx, dword ptr [esi + 038h]
push -1
push -1
push -1
push -1
push ecx
push edx
push eax
call near ptr _ZN9CMessages20InsertNumberInStringEPciiiiiiS0_
lea eax, [esp + 030h]
push eax
call near ptr _ZN9CMessages31InsertPlayerControlKeysInStringEPc
fild dword ptr ds:[unk_c17048]
fild dword ptr ds:[unk_c17044]
add esp, 024h
fld dword ptr ds:[unk_8652b0]
lea ecx, [esp + 010h]
fsub dword ptr [esi + 02Ch]
push ecx
fld st(2)
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmulp st(1), st(0)
fsubr st(0), st(2)
fstp dword ptr [esp + 4]
fld dword ptr ds:[unk_85951c]
fsub dword ptr [esi + 028h]
fld st(1)
fmul dword ptr ds:[unk_859520]
fmulp st(1), st(0)
fsubr st(0), st(1)
fstp dword ptr [esp]
fstp st(0)
fstp st(0)
call near ptr _ZN5CFont11PrintStringEffPc
push 0
call near ptr _ZN5CFont7SetEdgeEa
add esp, 010h
loc_58c238:
add esi, 044h
dec ebp
jne near ptr loc_58c0a4
pop edi
pop esi
pop ebp
pop ebx
add esp, 0190h
ret
db 090h,090h,090h
.text ends
end
