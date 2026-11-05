.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_GCPPInclude@D3DXShader@@QAEPAXI@Z:near
extern ?CallDefine@CPreProcessor@D3DXShader@@IAEHPAUD3DXTOKEN@2@PAVCNode@2@1@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z:near
extern ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:near
extern ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ:near
extern ?d3dxtok_parse@D3DXShader@@YGHXZ:near
extern aUnexpectedEn_0:byte
extern aUnexpectedToke:byte
extern a__file__:byte
extern a__line__:byte
extern unk_872aa8:byte
extern unk_c95858:byte
public ?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z
public loc_76e042
public loc_76e053
public loc_76e095
public loc_76e0b1
public loc_76e0fe
public loc_76e10c
public loc_76e15e
public loc_76e163
public loc_76e166
public loc_76e180
public loc_76e1a1
public loc_76e1d1
public loc_76e20b
public loc_76e20e
public loc_76e232
public loc_76e24f
public loc_76e252
public loc_76e268
public loc_76e279
public loc_76e27b
public loc_76e29b
public loc_76e2bb
public loc_76e2eb
public loc_76e30b
public loc_76e31f
public loc_76e32d
public loc_76e32f
.text segment byte public use32 'CODE'
?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
push esi
push edi
mov ebx, ecx
jmp near ptr loc_76e268
loc_76e042:
mov eax, dword ptr [ebx + 048h]
test eax, eax
je short loc_76e053
cmp dword ptr [eax + 8], 0
je near ptr loc_76e279
loc_76e053:
mov eax, dword ptr [ebx + 044h]
test eax, eax
je short loc_76e095
mov edi, dword ptr [ebp + 8]
push 8
pop ecx
lea esi, [eax + 010h]
rep movsd
mov ecx, dword ptr [ebx + 044h]
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [ebx + 044h], ecx
and dword ptr [eax + 0Ch], 0
mov edx, dword ptr [eax]
push 1
mov ecx, eax
call dword ptr [edx]
mov eax, dword ptr [ebx + 054h]
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [ebx + 054h]
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 014h], ecx
and dword ptr [ebx + 028h], 0
jmp short loc_76e0b1
loc_76e095:
push dword ptr [ebp + 8]
mov ecx, dword ptr [ebx + 054h]
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76e32f
mov eax, dword ptr [ebp + 8]
loc_76e0b1:
cmp dword ptr [eax], 1
jne near ptr loc_76e1d1
push 2
lea edi, [eax + 8]
mov esi, offset unk_872aa8
pop ecx
xor edx, edx
repe cmpsb
jne near ptr loc_76e1d1
xor ecx, ecx
cmp dword ptr [ebx + 028h], ecx
je near ptr loc_76e1d1
mov dword ptr ds:[unk_c95858], ebx
mov eax, dword ptr [ebx + 038h]
xor edi, edi
inc edi
mov dword ptr [ebx + 028h], ecx
mov dword ptr [ebx + 02Ch], ecx
mov dword ptr [ebx + 034h], edi
mov dword ptr [ebx + 03Ch], eax
call near ptr ?d3dxtok_parse@D3DXShader@@YGHXZ
test eax, eax
je short loc_76e0fe
mov dword ptr [ebx + 02Ch], edi
loc_76e0fe:
mov ecx, dword ptr [ebx + 040h]
xor esi, esi
cmp ecx, esi
je short loc_76e10c
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_76e10c:
cmp dword ptr [ebx + 028h], esi
mov dword ptr [ebx + 040h], esi
jne short loc_76e166
cmp dword ptr [ebx + 02Ch], esi
jne short loc_76e166
mov ecx, dword ptr [ebx + 054h]
lea esi, [ebx + 060h]
push esi
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76e32f
mov esi, dword ptr [esi]
cmp esi, 0Ch
je short loc_76e163
cmp esi, 0Dh
je short loc_76e163
cmp dword ptr [ebx + 038h], 0
je short loc_76e15e
push offset aUnexpectedToke
push 05DDh
push dword ptr [ebp + 8]
lea eax, [ebx + 4]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_76e15e:
mov dword ptr [ebx + 02Ch], edi
jmp short loc_76e166
loc_76e163:
mov dword ptr [ebx + 028h], edi
loc_76e166:
cmp dword ptr [ebx + 028h], 0
jne short loc_76e1a1
mov ecx, dword ptr [ebx + 054h]
call near ptr ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ
mov ecx, dword ptr [ebx + 044h]
test ecx, ecx
je short loc_76e180
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_76e180:
mov ecx, dword ptr [ebx + 054h]
and dword ptr [ebx + 044h], 0
lea eax, [ebx + 060h]
push eax
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76e32f
mov dword ptr [ebx + 028h], edi
loc_76e1a1:
mov eax, dword ptr [ebx + 050h]
mov dword ptr [ebx + 054h], eax
mov eax, dword ptr [ebx + 03Ch]
test eax, eax
mov dword ptr [ebx + 038h], eax
je near ptr loc_76e268
mov edi, dword ptr [ebp + 8]
push 8
lea esi, [ebx + 060h]
pop ecx
rep movsd
mov eax, dword ptr [ebx + 030h]
neg eax
sbb eax, eax
and eax, 080004005h
jmp near ptr loc_76e32f
loc_76e1d1:
mov ecx, dword ptr [eax]
cmp ecx, 0Dh
je near ptr loc_76e29b
cmp ecx, 9
jne short loc_76e20e
lea ecx, [ebp - 4]
push ecx
lea ecx, [ebp - 8]
push ecx
push dword ptr [eax + 8]
mov ecx, ebx
call near ptr ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z
test eax, eax
je short loc_76e20b
push dword ptr [ebp - 4]
mov ecx, ebx
push dword ptr [ebp - 8]
push dword ptr [ebp + 8]
call near ptr ?CallDefine@CPreProcessor@D3DXShader@@IAEHPAUD3DXTOKEN@2@PAVCNode@2@1@Z
test eax, eax
jne short loc_76e268
loc_76e20b:
mov eax, dword ptr [ebp + 8]
loc_76e20e:
cmp dword ptr [eax], 9
jne short loc_76e252
mov esi, dword ptr [eax + 8]
push 9
mov edi, offset a__file__
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76e232
mov dword ptr [eax], 0Ah
mov ecx, dword ptr [ebx + 054h]
mov ecx, dword ptr [ecx + 018h]
jmp short loc_76e24f
loc_76e232:
mov esi, dword ptr [eax + 8]
push 9
mov edi, offset a__line__
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76e252
mov dword ptr [eax], 2
mov ecx, dword ptr [ebx + 054h]
mov ecx, dword ptr [ecx + 01Ch]
loc_76e24f:
mov dword ptr [eax + 8], ecx
loc_76e252:
xor ecx, ecx
cmp dword ptr [eax], 0Ch
sete cl
xor esi, esi
cmp dword ptr [ebx + 038h], esi
mov dword ptr [ebx + 028h], ecx
jne near ptr loc_76e2eb
loc_76e268:
cmp dword ptr [ebx + 030h], 0
je near ptr loc_76e042
mov eax, 080004005h
jmp short loc_76e27b
loc_76e279:
xor eax, eax
loc_76e27b:
mov ecx, dword ptr [ebx + 054h]
mov edx, dword ptr [ecx + 018h]
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx + 010h], edx
mov edx, dword ptr [ebx + 054h]
mov edx, dword ptr [edx + 01Ch]
mov dword ptr [ecx + 014h], edx
mov dword ptr [ecx], 0Dh
jmp near ptr loc_76e32f
loc_76e29b:
mov ecx, dword ptr [ebx + 050h]
cmp dword ptr [ecx + 038h], 0
je short loc_76e2bb
push offset aUnexpectedEn_0
push 05DEh
push eax
lea eax, [ebx + 4]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_76e2bb:
mov ecx, dword ptr [ebx + 050h]
cmp dword ptr [ecx + 06Ch], 0
je short loc_76e32d
mov eax, dword ptr [ecx + 06Ch]
xor esi, esi
inc esi
mov dword ptr [ebx + 050h], eax
and dword ptr [ecx + 06Ch], 0
push esi
call near ptr ??_GCPPInclude@D3DXShader@@QAEPAXI@Z
mov eax, dword ptr [ebx + 050h]
mov dword ptr [ebx + 054h], eax
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax], 0Ch
mov dword ptr [ebx + 028h], esi
jmp short loc_76e32d
loc_76e2eb:
mov ecx, dword ptr [ebx + 048h]
cmp ecx, esi
je short loc_76e32d
cmp dword ptr [ecx + 4], esi
je short loc_76e32d
cmp dword ptr [eax], 1
jne short loc_76e31f
cmp byte ptr [eax + 9], 0
jne short loc_76e31f
cmp byte ptr [eax + 8], 07Bh
jne short loc_76e30b
inc dword ptr [ecx + 8]
loc_76e30b:
cmp byte ptr [eax + 8], 07Dh
jne short loc_76e31f
mov ecx, dword ptr [ebx + 048h]
mov edx, dword ptr [ecx + 8]
cmp edx, esi
je short loc_76e31f
dec edx
mov dword ptr [ecx + 8], edx
loc_76e31f:
mov ecx, dword ptr [ebx + 048h]
cmp dword ptr [ecx + 8], esi
jne short loc_76e32d
mov dword ptr [eax], 0Dh
loc_76e32d:
xor eax, eax
loc_76e32f:
pop edi
pop esi
pop ebx
leave
ret 4
.text ends
end
