.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheText:byte
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont12SetScaleLangEf:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA:near
extern unk_85862c:byte
extern unk_859520:byte
extern unk_859524:byte
extern unk_859994:byte
extern unk_8599d0:byte
extern unk_c17044:byte
extern unk_c17048:byte
public _ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh
public loc_573efc
public loc_573fba
public loc_573fc1
public loc_574009
.text segment byte public use32 'CODE'
_ZN12CMenuManager10DrawWindowERK5CRectPch5CRGBAhh:
mov al, byte ptr [esp + 018h]
test al, al
push esi
mov esi, dword ptr [esp + 8]
push edi
je short loc_573efc
lea eax, [esp + 018h]
push eax
push esi
call near ptr _ZN9CSprite2d8DrawRectERK5CRectRK5CRGBA
add esp, 8
loc_573efc:
mov edi, dword ptr [esp + 010h]
test edi, edi
je near ptr loc_574009
cmp byte ptr [edi], 0
je near ptr loc_574009
mov ecx, dword ptr [esi + 8]
push ecx
call near ptr _ZN5CFont8SetWrapxEf
mov dl, byte ptr [esp + 018h]
xor eax, eax
mov al, 0E1h
sub al, dl
add esp, 4
push 0FFh
lea ecx, [esp + 024h]
push eax
push eax
push eax
call near ptr _ZN5CRGBAC2Ehhhh
mov edx, dword ptr [eax]
push edx
call near ptr _ZN5CFont8SetColorE5CRGBA
add esp, 4
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 030h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push 2
call near ptr _ZN5CFont7SetEdgeEa
push 1
call near ptr _ZN5CFont14SetOrientationEh
push 0
call near ptr _ZN5CFont12SetFontStyleEh
fild dword ptr ds:[unk_c17048]
add esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_859994]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fstp dword ptr [esp]
call near ptr _ZN5CFont12SetScaleLangEf
fld dword ptr [esi + 0Ch]
fcomp dword ptr [esi + 4]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_573fba
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 020h], ecx
jmp short loc_573fc1
loc_573fba:
mov edx, dword ptr [esi + 4]
mov dword ptr [esp + 020h], edx
loc_573fc1:
push edi
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
fild dword ptr ds:[unk_c17048]
push eax
sub esp, 8
fmul dword ptr ds:[unk_859524]
fmul dword ptr ds:[unk_8599d0]
fsubr dword ptr [esp + 02Ch]
fstp dword ptr [esp + 4]
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_859520]
fmul dword ptr ds:[unk_85862c]
fadd dword ptr [esi]
fstp dword ptr [esp]
call near ptr _ZN5CFont11PrintStringEffPc
add esp, 0Ch
loc_574009:
pop edi
pop esi
ret 018h
db 090h,090h
.text ends
end
