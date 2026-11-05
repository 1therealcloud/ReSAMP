.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CPPInclude@D3DXShader@@QAE@XZ:near
extern ??_GCPPInclude@D3DXShader@@QAEPAXI@Z:near
extern ?Error@CPreProcessor@D3DXShader@@IAAXPBDZZ:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:near
extern ?InitializeFromFile@CPPInclude@D3DXShader@@QAEJPBXHPAVCTAlloc@2@PAVCTErrors@2@PAUID3DXInclude@@W4_D3DXINCLUDE_TYPE@@0@Z:near
extern _Znwj:near
extern __imp__GetFullPathNameA@16:byte
extern __snprintf:near
extern aIncludeInterfa:byte
extern aSS:byte
extern aSyntaxError:byte
extern aTooManyNestedI:byte
public ?DoInclude@CPreProcessor@D3DXShader@@IAEJXZ
public loc_76bed1
public loc_76bedb
public loc_76bee0
public loc_76bee3
public loc_76bf04
public loc_76bf0b
public loc_76bf22
public loc_76bf37
public loc_76bf62
public loc_76bf80
public loc_76bf84
public loc_76bf89
public loc_76bfc4
public loc_76bfd0
public loc_76bfe5
public loc_76bfe9
public loc_76c000
public loc_76c002
public loc_76c00d
public loc_76c041
public loc_76c04c
public loc_76c04d
.text segment byte public use32 'CODE'
?DoInclude@CPreProcessor@D3DXShader@@IAEJXZ:
push ebp
mov ebp, esp
sub esp, 0218h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 080h]
mov ecx, dword ptr [esi + 054h]
push edi
lea edi, [esi + 060h]
push edi
or eax, 0Ch
push eax
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
xor ecx, ecx
cmp eax, ecx
jl near ptr loc_76c04d
mov eax, dword ptr [edi]
sub eax, 0Ah
push ebx
push 1
pop ebx
je short loc_76bee0
dec eax
je short loc_76bedb
push offset aSyntaxError
push esi
call near ptr ?Error@CPreProcessor@D3DXShader@@IAAXPBDZZ
pop ecx
pop ecx
loc_76bed1:
mov eax, 080004005h
jmp near ptr loc_76c04c
loc_76bedb:
mov dword ptr [ebp - 8], ebx
jmp short loc_76bee3
loc_76bee0:
mov dword ptr [ebp - 8], ecx
loc_76bee3:
mov edx, dword ptr [esi + 058h]
cmp edx, ecx
mov eax, dword ptr [esi + 068h]
mov dword ptr [ebp - 4], eax
jne short loc_76bf04
mov eax, dword ptr [esi + 054h]
cmp dword ptr [eax + 018h], ecx
jne short loc_76bf04
push offset aIncludeInterfa
push 05E1h
jmp short loc_76bf22
loc_76bf04:
mov eax, dword ptr [esi + 050h]
test eax, eax
je short loc_76bf37
loc_76bf0b:
mov eax, dword ptr [eax + 06Ch]
inc ecx
test eax, eax
jne short loc_76bf0b
cmp ecx, 020h
jb short loc_76bf37
push offset aTooManyNestedI
push 05E2h
loc_76bf22:
lea eax, [esi + 4]
push edi
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 02Ch], ebx
jmp short loc_76bed1
loc_76bf37:
test edx, edx
jne near ptr loc_76bfd0
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 0114h]
push eax
mov edi, 0104h
push edi
push dword ptr [ebp - 4]
call dword ptr ds:[__imp__GetFullPathNameA@16]
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp - 0114h]
loc_76bf62:
mov bl, byte ptr [ecx]
mov dl, bl
cmp bl, byte ptr [eax]
jne short loc_76bf84
test dl, dl
je short loc_76bf80
mov bl, byte ptr [ecx + 1]
mov dl, bl
cmp bl, byte ptr [eax + 1]
jne short loc_76bf84
inc ecx
inc ecx
inc eax
inc eax
test dl, dl
jne short loc_76bf62
loc_76bf80:
xor eax, eax
jmp short loc_76bf89
loc_76bf84:
sbb eax, eax
sbb eax, -1
loc_76bf89:
test eax, eax
je short loc_76bfc4
push dword ptr [ebp - 4]
mov eax, dword ptr [esi + 050h]
push dword ptr [eax + 060h]
lea eax, [ebp - 0218h]
push offset aSS
push edi
push eax
call near ptr __snprintf
add esp, 014h
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 0114h]
push eax
push edi
lea eax, [ebp - 0218h]
push eax
call dword ptr ds:[__imp__GetFullPathNameA@16]
loc_76bfc4:
lea eax, [ebp - 0114h]
xor ebx, ebx
mov dword ptr [ebp - 4], eax
inc ebx
loc_76bfd0:
mov eax, dword ptr [esi + 050h]
test eax, eax
je short loc_76bfe5
cmp dword ptr [eax + 058h], 0
je short loc_76bfe5
mov eax, dword ptr [eax + 064h]
mov dword ptr [ebp - 0Ch], eax
jmp short loc_76bfe9
loc_76bfe5:
and dword ptr [ebp - 0Ch], 0
loc_76bfe9:
push 070h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76c000
mov ecx, eax
call near ptr ??0CPPInclude@D3DXShader@@QAE@XZ
mov edi, eax
jmp short loc_76c002
loc_76c000:
xor edi, edi
loc_76c002:
test edi, edi
jne short loc_76c00d
mov eax, 08007000Eh
jmp short loc_76c04c
loc_76c00d:
push dword ptr [ebp - 0Ch]
lea eax, [esi + 4]
push dword ptr [ebp - 8]
mov ecx, edi
push dword ptr [esi + 058h]
push eax
push esi
push 0
push dword ptr [ebp - 4]
call near ptr ?InitializeFromFile@CPPInclude@D3DXShader@@QAEJPBXHPAVCTAlloc@2@PAVCTErrors@2@PAUID3DXInclude@@W4_D3DXINCLUDE_TYPE@@0@Z
test eax, eax
mov dword ptr [ebp - 8], eax
jge short loc_76c041
push ebx
mov ecx, edi
mov dword ptr [esi + 030h], ebx
mov dword ptr [esi + 02Ch], ebx
call near ptr ??_GCPPInclude@D3DXShader@@QAEPAXI@Z
mov eax, dword ptr [ebp - 8]
jmp short loc_76c04c
loc_76c041:
mov eax, dword ptr [esi + 050h]
mov dword ptr [edi + 06Ch], eax
mov dword ptr [esi + 050h], edi
xor eax, eax
loc_76c04c:
pop ebx
loc_76c04d:
pop edi
pop esi
leave
ret
.text ends
end
