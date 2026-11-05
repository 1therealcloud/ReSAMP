.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14AsciiToGxtCharPKcPc:near
extern _ZN5CFont11PrintStringEffPc:near
extern _ZN5CFont12SetDropColorE5CRGBA:near
extern _ZN5CFont12SetFontStyleEh:near
extern _ZN5CFont14SetOrientationEh:near
extern _ZN5CFont15SetProportionalEh:near
extern _ZN5CFont19SetRightJustifyWrapEf:near
extern _ZN5CFont7SetEdgeEa:near
extern _ZN5CFont8SetColorE5CRGBA:near
extern _ZN5CFont8SetScaleEf:near
extern _ZN5CFont8SetWrapxEf:near
extern _ZN5CRGBAC2Ehhhh:near
extern aTrapD:byte
extern aTriggerD:byte
extern sprintf:near
extern trapDisplay:byte
extern triggerDisplay:byte
extern unk_858c54:byte
extern unk_c8ce28:byte
extern unk_c8cea8:byte
public _Z19SecuromStateDisplayv
public loc_744b72
public loc_744bbc
public loc_744bdc
public loc_744c29
public loc_744c49
public loc_744c60
public loc_744caa
public loc_744cca
public loc_744d17
public loc_744d37
.text segment byte public use32 'CODE'
_Z19SecuromStateDisplayv:
sub esp, 0204h
push esi
push edi
push 0FFh
push 0C8h
push 0C8h
push 0C8h
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
mov eax, dword ptr [eax]
push eax
call near ptr _ZN5CFont8SetColorE5CRGBA
push 1
call near ptr _ZN5CFont12SetFontStyleEh
push 03F4CCCCDh
push 03F000000h
call near ptr _ZN5CFont8SetScaleEf
push 2
call near ptr _ZN5CFont7SetEdgeEa
add esp, 014h
push 0FFh
push 0
push 0
push 0
lea ecx, [esp + 018h]
call near ptr _ZN5CRGBAC2Ehhhh
mov ecx, dword ptr [eax]
push ecx
call near ptr _ZN5CFont12SetDropColorE5CRGBA
push 1
call near ptr _ZN5CFont15SetProportionalEh
push 044200000h
call near ptr _ZN5CFont8SetWrapxEf
push 0
call near ptr _ZN5CFont19SetRightJustifyWrapEf
push 1
call near ptr _ZN5CFont14SetOrientationEh
add esp, 014h
xor esi, esi
mov edi, 08Ch
loc_744b72:
mov eax, dword ptr [esi*4 + triggerDisplay]
test eax, eax
jbe short loc_744bdc
push esi
lea edx, [esp + 010h]
push offset aTriggerD
push edx
call near ptr sprintf
lea eax, [esp + 0118h]
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 014h
test edi, edi
lea edx, [esp + 010Ch]
mov dword ptr [esp + 8], edi
fild dword ptr [esp + 8]
push edx
jge short loc_744bbc
fadd dword ptr ds:[unk_858c54]
loc_744bbc:
push ecx
fstp dword ptr [esp]
push 041F00000h
call near ptr _ZN5CFont11PrintStringEffPc
mov eax, dword ptr [esi*4 + triggerDisplay]
add esp, 0Ch
dec eax
mov dword ptr [esi*4 + triggerDisplay], eax
loc_744bdc:
mov eax, dword ptr [esi*4 + unk_c8cea8]
test eax, eax
jbe short loc_744c49
lea eax, [esi + 010h]
push eax
lea ecx, [esp + 010h]
push offset aTriggerD
push ecx
call near ptr sprintf
lea edx, [esp + 0118h]
push edx
lea eax, [esp + 01Ch]
push eax
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 014h
test edi, edi
lea ecx, [esp + 010Ch]
mov dword ptr [esp + 8], edi
fild dword ptr [esp + 8]
push ecx
jge short loc_744c29
fadd dword ptr ds:[unk_858c54]
loc_744c29:
push ecx
fstp dword ptr [esp]
push 043200000h
call near ptr _ZN5CFont11PrintStringEffPc
mov eax, dword ptr [esi*4 + unk_c8cea8]
add esp, 0Ch
dec eax
mov dword ptr [esi*4 + unk_c8cea8], eax
loc_744c49:
add edi, 0Ch
inc esi
cmp edi, 014Ch
jb near ptr loc_744b72
xor esi, esi
mov edi, 08Ch
loc_744c60:
mov eax, dword ptr [esi*4 + trapDisplay]
test eax, eax
jbe short loc_744cca
push esi
lea edx, [esp + 010h]
push offset aTrapD
push edx
call near ptr sprintf
lea eax, [esp + 0118h]
push eax
lea ecx, [esp + 01Ch]
push ecx
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 014h
test edi, edi
lea edx, [esp + 010Ch]
mov dword ptr [esp + 8], edi
fild dword ptr [esp + 8]
push edx
jge short loc_744caa
fadd dword ptr ds:[unk_858c54]
loc_744caa:
push ecx
fstp dword ptr [esp]
push 043AF0000h
call near ptr _ZN5CFont11PrintStringEffPc
mov eax, dword ptr [esi*4 + trapDisplay]
add esp, 0Ch
dec eax
mov dword ptr [esi*4 + trapDisplay], eax
loc_744cca:
mov eax, dword ptr [esi*4 + unk_c8ce28]
test eax, eax
jbe short loc_744d37
lea eax, [esi + 010h]
push eax
lea ecx, [esp + 010h]
push offset aTrapD
push ecx
call near ptr sprintf
lea edx, [esp + 0118h]
push edx
lea eax, [esp + 01Ch]
push eax
call near ptr _Z14AsciiToGxtCharPKcPc
add esp, 014h
test edi, edi
lea ecx, [esp + 010Ch]
mov dword ptr [esp + 8], edi
fild dword ptr [esp + 8]
push ecx
jge short loc_744d17
fadd dword ptr ds:[unk_858c54]
loc_744d17:
push ecx
fstp dword ptr [esp]
push 043E10000h
call near ptr _ZN5CFont11PrintStringEffPc
mov eax, dword ptr [esi*4 + unk_c8ce28]
add esp, 0Ch
dec eax
mov dword ptr [esi*4 + unk_c8ce28], eax
loc_744d37:
add edi, 0Ch
inc esi
cmp edi, 014Ch
jb near ptr loc_744c60
pop edi
pop esi
add esp, 0204h
ret
.text ends
end
