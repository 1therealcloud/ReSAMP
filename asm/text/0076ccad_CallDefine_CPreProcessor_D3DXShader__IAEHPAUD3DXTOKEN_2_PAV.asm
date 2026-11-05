.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z:near
extern ??0CTokenize@D3DXShader@@QAE@XZ:near
extern ??1CTokenize@D3DXShader@@QAE@XZ:near
extern ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?Escape@CPreProcessor@D3DXShader@@IAEIPBDIPAD@Z:near
extern ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z:near
extern ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z:near
extern _Znwj:near
extern a@:byte
extern aArg:byte
extern aNotEnoughActua:byte
extern aUnexpectedEndO:byte
extern unk_872aa8:byte
extern unk_877928:byte
extern unk_877a18:byte
public ?CallDefine@CPreProcessor@D3DXShader@@IAEHPAUD3DXTOKEN@2@PAVCNode@2@1@Z
public loc_76ccd2
public loc_76cceb
public loc_76cced
public loc_76cd01
public loc_76cd14
public loc_76cd66
public loc_76cd7c
public loc_76cdba
public loc_76cdd1
public loc_76cdf7
public loc_76ce11
public loc_76ce43
public loc_76ce45
public loc_76ce55
public loc_76ce6d
public loc_76ce7d
public loc_76ce93
public loc_76ce95
public loc_76ceae
public loc_76ced9
public loc_76cede
public loc_76cee1
public loc_76cef1
public loc_76cf06
public loc_76cf35
public loc_76cf6f
public loc_76cf8d
public loc_76cfad
public loc_76cfbf
public loc_76cfc5
public loc_76cfe3
public loc_76cfe7
public loc_76cfec
public loc_76d000
public loc_76d00c
public loc_76d025
public loc_76d027
public loc_76d03d
public loc_76d043
public loc_76d059
public loc_76d05b
public loc_76d06e
public loc_76d07e
public loc_76d08a
public loc_76d094
public loc_76d0af
public loc_76d0e9
public loc_76d0fc
public loc_76d120
public loc_76d17b
public loc_76d194
public loc_76d196
public loc_76d1b6
public loc_76d1ca
public loc_76d1da
public loc_76d1f4
public loc_76d1f8
public loc_76d304
public loc_76d31b
public loc_76d330
public loc_76d333
public loc_76d33a
public loc_76d357
public loc_76d35c
public loc_76d369
public loc_76d375
public loc_76d377
.text segment byte public use32 'CODE'
?CallDefine@CPreProcessor@D3DXShader@@IAEHPAUD3DXTOKEN@2@PAVCNode@2@1@Z:
push ebp
mov ebp, esp
sub esp, 078h
push ebx
push esi
mov esi, ecx
xor ecx, ecx
cmp dword ptr [ebp + 0Ch], ecx
push edi
mov dword ptr [ebp - 4], esi
mov dword ptr [ebp - 014h], ecx
mov dword ptr [ebp - 8], ecx
jne short loc_76cd14
mov edi, dword ptr [ebp + 010h]
cmp edi, ecx
lea ebx, [ebp - 8]
je short loc_76cd01
loc_76ccd2:
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76cceb
lea ecx, [edi + 010h]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76cced
loc_76cceb:
xor eax, eax
loc_76cced:
test eax, eax
mov dword ptr [ebx], eax
je near ptr loc_76d357
mov edi, dword ptr [edi + 0Ch]
test edi, edi
lea ebx, [eax + 0Ch]
jne short loc_76ccd2
loc_76cd01:
mov eax, dword ptr [esi + 044h]
mov dword ptr [ebx], eax
mov eax, dword ptr [ebp - 8]
mov dword ptr [esi + 044h], eax
xor eax, eax
inc eax
jmp near ptr loc_76d377
loc_76cd14:
mov eax, dword ptr [esi + 044h]
cmp eax, ecx
je short loc_76cd66
lea edx, [esi + 060h]
push 8
lea esi, [eax + 010h]
pop ecx
mov edi, edx
rep movsd
cmp dword ptr [edx], 1
mov dword ptr [ebp - 010h], edx
jne near ptr loc_76d357
mov esi, dword ptr [ebp - 4]
add esi, 068h
push 2
mov edi, offset unk_877928
pop ecx
xor edx, edx
mov dword ptr [ebp - 01Ch], esi
repe cmpsb
jne near ptr loc_76d357
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [ebp - 4]
mov dword ptr [edx + 044h], ecx
and dword ptr [eax + 0Ch], 0
mov edx, dword ptr [eax]
push 1
mov ecx, eax
call dword ptr [edx]
jmp short loc_76cdba
loc_76cd66:
mov ecx, dword ptr [esi + 054h]
mov eax, dword ptr [ecx]
cmp eax, dword ptr [ecx + 4]
jae short loc_76cd7c
cmp byte ptr [eax], 028h
jne near ptr loc_76d357
mov esi, dword ptr [ebp - 4]
loc_76cd7c:
lea edi, [esi + 060h]
push edi
push dword ptr [esi + 080h]
mov dword ptr [ebp - 010h], edi
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76d357
cmp dword ptr [edi], 1
jne near ptr loc_76d357
mov esi, dword ptr [ebp - 4]
add esi, 068h
push 2
mov edi, offset unk_877928
pop ecx
xor eax, eax
mov dword ptr [ebp - 01Ch], esi
repe cmpsb
jne near ptr loc_76d357
loc_76cdba:
mov ebx, dword ptr [ebp - 4]
and dword ptr [ebp - 018h], 0
mov edi, dword ptr [ebp - 010h]
lea eax, [ebp - 014h]
mov dword ptr [ebp - 0Ch], 1
mov dword ptr [ebp - 020h], eax
loc_76cdd1:
mov eax, dword ptr [ebx + 044h]
test eax, eax
je short loc_76cdf7
mov edi, dword ptr [ebp - 010h]
push 8
pop ecx
lea esi, [eax + 010h]
rep movsd
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [ebx + 044h], ecx
and dword ptr [eax + 0Ch], 0
mov edx, dword ptr [eax]
push 1
mov ecx, eax
call dword ptr [edx]
jmp short loc_76ce11
loc_76cdf7:
mov ecx, dword ptr [ebx + 054h]
push edi
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76d357
mov ebx, dword ptr [ebp - 4]
loc_76ce11:
mov edi, dword ptr [ebp - 010h]
cmp dword ptr [edi], 0Dh
je near ptr loc_76cf6f
mov esi, dword ptr [ebp - 020h]
cmp dword ptr [esi], 0
jne short loc_76ce55
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76ce43
push offset aArg
push 0
push 0
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_76ce45
loc_76ce43:
xor eax, eax
loc_76ce45:
test eax, eax
mov dword ptr [esi], eax
je near ptr loc_76d357
add eax, 8
mov dword ptr [ebp - 018h], eax
loc_76ce55:
cmp dword ptr [ebp - 0Ch], 1
jne short loc_76ce7d
cmp dword ptr [edi], 1
jne short loc_76ce7d
mov eax, dword ptr [ebp - 01Ch]
mov al, byte ptr [eax]
cmp al, 02Ch
je short loc_76ce6d
cmp al, 029h
jne short loc_76ce7d
loc_76ce6d:
cmp byte ptr [ebx + 069h], 0
jne short loc_76ce7d
mov eax, dword ptr [esi]
add eax, 0Ch
mov dword ptr [ebp - 020h], eax
jmp short loc_76ceae
loc_76ce7d:
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76ce93
push edi
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76ce95
loc_76ce93:
xor eax, eax
loc_76ce95:
test eax, eax
mov ecx, dword ptr [ebp - 018h]
mov dword ptr [ecx], eax
je near ptr loc_76d357
mov ebx, dword ptr [ebp - 4]
mov edi, dword ptr [ebp - 010h]
add eax, 0Ch
mov dword ptr [ebp - 018h], eax
loc_76ceae:
cmp dword ptr [edi], 1
jne short loc_76cee1
cmp byte ptr [ebx + 069h], 0
jne short loc_76cee1
mov eax, dword ptr [ebp - 01Ch]
movsx eax, byte ptr [eax]
sub eax, 028h
je short loc_76cede
dec eax
je short loc_76ced9
sub eax, 032h
je short loc_76cede
dec eax
dec eax
je short loc_76ced9
sub eax, 01Eh
je short loc_76cede
dec eax
dec eax
jne short loc_76cee1
loc_76ced9:
dec dword ptr [ebp - 0Ch]
jmp short loc_76cee1
loc_76cede:
inc dword ptr [ebp - 0Ch]
loc_76cee1:
cmp dword ptr [ebp - 0Ch], 0
jne near ptr loc_76cdd1
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp - 014h]
loc_76cef1:
xor edx, edx
cmp eax, edx
je short loc_76cf06
cmp dword ptr [eax + 8], edx
je short loc_76cf06
mov ecx, dword ptr [ecx + 0Ch]
cmp ecx, edx
mov eax, dword ptr [eax + 0Ch]
jne short loc_76cef1
loc_76cf06:
cmp ecx, edx
jne near ptr loc_76d33a
cmp eax, edx
jne near ptr loc_76d33a
lea eax, [ebp - 8]
mov dword ptr [ebp + 8], eax
mov eax, dword ptr [ebp + 010h]
cmp eax, edx
mov dword ptr [ebp - 010h], edx
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 01Ch], edx
mov dword ptr [ebp - 020h], eax
je near ptr loc_76d1ca
mov ebx, eax
loc_76cf35:
mov eax, dword ptr [ebp + 8]
add ebx, 010h
cmp dword ptr [ebp - 010h], 0
mov dword ptr [ebp - 018h], eax
jne short loc_76cfad
cmp dword ptr [ebp - 0Ch], 0
jne short loc_76cfad
mov ecx, dword ptr [ebx]
xor eax, eax
inc eax
cmp ecx, eax
jne short loc_76cf8d
push 2
mov edi, offset unk_872aa8
lea esi, [ebx + 8]
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76cf8d
mov dword ptr [ebp - 01Ch], ebx
mov dword ptr [ebp - 010h], eax
jmp near ptr loc_76d1b6
loc_76cf6f:
push offset aUnexpectedEndO
push 05EBh
push dword ptr [ebp + 8]
add ebx, 4
push ebx
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
jmp near ptr loc_76d357
loc_76cf8d:
cmp dword ptr [ebx], eax
jne short loc_76cfad
push 3
mov edi, offset a@
lea esi, [ebx + 8]
pop ecx
xor edx, edx
repe cmpsb
jne short loc_76cfad
mov dword ptr [ebp - 01Ch], ebx
mov dword ptr [ebp - 0Ch], eax
jmp near ptr loc_76d1b6
loc_76cfad:
cmp dword ptr [ebx], 9
jne near ptr loc_76d043
mov ecx, dword ptr [ebp - 014h]
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 010h], ecx
loc_76cfbf:
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [eax + 018h]
loc_76cfc5:
mov dl, byte ptr [esi]
mov cl, dl
cmp dl, byte ptr [edi]
jne short loc_76cfe7
test cl, cl
je short loc_76cfe3
mov dl, byte ptr [esi + 1]
mov cl, dl
cmp dl, byte ptr [edi + 1]
jne short loc_76cfe7
inc esi
inc esi
inc edi
inc edi
test cl, cl
jne short loc_76cfc5
loc_76cfe3:
xor ecx, ecx
jmp short loc_76cfec
loc_76cfe7:
sbb ecx, ecx
sbb ecx, -1
loc_76cfec:
test ecx, ecx
je short loc_76d000
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [eax + 0Ch]
test eax, eax
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [ebp + 010h], ecx
jne short loc_76cfbf
loc_76d000:
test eax, eax
je short loc_76d043
mov eax, dword ptr [ebp + 010h]
mov esi, dword ptr [eax + 8]
jmp short loc_76d03d
loc_76d00c:
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76d025
lea ecx, [esi + 010h]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76d027
loc_76d025:
xor eax, eax
loc_76d027:
test eax, eax
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx], eax
je near ptr loc_76d357
mov esi, dword ptr [esi + 0Ch]
add eax, 0Ch
mov dword ptr [ebp + 8], eax
loc_76d03d:
test esi, esi
jne short loc_76d00c
jmp short loc_76d06e
loc_76d043:
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76d059
push ebx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76d05b
loc_76d059:
xor eax, eax
loc_76d05b:
test eax, eax
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx], eax
je near ptr loc_76d357
add eax, 0Ch
mov dword ptr [ebp + 8], eax
loc_76d06e:
cmp dword ptr [ebp - 010h], 0
jne short loc_76d07e
cmp dword ptr [ebp - 0Ch], 0
je near ptr loc_76d1b6
loc_76d07e:
mov ecx, dword ptr [ebp - 018h]
mov esi, dword ptr [ecx]
xor edi, edi
xor eax, eax
inc edi
jmp short loc_76d0af
loc_76d08a:
test eax, eax
je short loc_76d094
cmp eax, dword ptr [esi + 028h]
je short loc_76d094
inc edi
loc_76d094:
mov ecx, dword ptr [ebp - 4]
push 0
push dword ptr [esi + 02Ch]
push dword ptr [esi + 028h]
call near ptr ?Escape@CPreProcessor@D3DXShader@@IAEIPBDIPAD@Z
add edi, eax
mov eax, dword ptr [esi + 028h]
add eax, dword ptr [esi + 02Ch]
mov esi, dword ptr [esi + 0Ch]
loc_76d0af:
test esi, esi
jne short loc_76d08a
mov ecx, dword ptr [ebp - 4]
inc edi
push edi
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
mov edi, eax
test edi, edi
je near ptr loc_76d357
mov ecx, dword ptr [ebp - 018h]
xor eax, eax
cmp dword ptr [ebp - 010h], eax
mov dword ptr [ebp + 010h], 1
sete bl
dec bl
and bl, 0FBh
add bl, 027h
mov byte ptr [edi], bl
mov esi, dword ptr [ecx]
cmp esi, eax
je short loc_76d120
loc_76d0e9:
test eax, eax
je short loc_76d0fc
cmp eax, dword ptr [esi + 028h]
je short loc_76d0fc
mov eax, dword ptr [ebp + 010h]
inc dword ptr [ebp + 010h]
mov byte ptr [edi + eax*1], 020h
loc_76d0fc:
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp - 4]
add eax, edi
push eax
push dword ptr [esi + 02Ch]
push dword ptr [esi + 028h]
call near ptr ?Escape@CPreProcessor@D3DXShader@@IAEIPBDIPAD@Z
add dword ptr [ebp + 010h], eax
mov eax, dword ptr [esi + 02Ch]
add eax, dword ptr [esi + 028h]
mov esi, dword ptr [esi + 0Ch]
test esi, esi
jne short loc_76d0e9
loc_76d120:
mov esi, dword ptr [ebp + 010h]
lea ecx, [ebp - 078h]
mov byte ptr [edi + esi*1], bl
call near ptr ??0CTokenize@D3DXShader@@QAE@XZ
mov ebx, dword ptr [ebp - 4]
lea eax, [ebx + 4]
push eax
mov eax, dword ptr [ebp - 01Ch]
push ebx
push dword ptr [eax + 014h]
inc esi
push dword ptr [eax + 010h]
lea ecx, [ebp - 078h]
push esi
push edi
call near ptr ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z
test eax, eax
lea ecx, [ebp - 078h]
jl near ptr loc_76d333
lea eax, [ebp - 040h]
push eax
push dword ptr [ebx + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl near ptr loc_76d330
mov esi, dword ptr [ebp - 018h]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_76d17b
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_76d17b:
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_76d194
lea ecx, [ebp - 040h]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
jmp short loc_76d196
loc_76d194:
xor eax, eax
loc_76d196:
test eax, eax
mov dword ptr [esi], eax
lea ecx, [ebp - 078h]
je near ptr loc_76d333
and dword ptr [ebp - 0Ch], 0
and dword ptr [ebp - 010h], 0
add eax, 0Ch
mov dword ptr [ebp + 8], eax
call near ptr ??1CTokenize@D3DXShader@@QAE@XZ
loc_76d1b6:
mov eax, dword ptr [ebp - 020h]
mov ebx, dword ptr [eax + 0Ch]
test ebx, ebx
mov dword ptr [ebp - 020h], ebx
jne near ptr loc_76cf35
mov ebx, dword ptr [ebp - 4]
loc_76d1ca:
cmp dword ptr [ebp - 8], 0
lea eax, [ebp - 8]
mov dword ptr [ebp + 8], eax
je near ptr loc_76d31b
loc_76d1da:
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
mov dword ptr [ebp + 0Ch], eax
mov eax, dword ptr [eax + 0Ch]
test eax, eax
mov dword ptr [ebp - 01Ch], eax
je short loc_76d1f4
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ebp - 020h], eax
jmp short loc_76d1f8
loc_76d1f4:
and dword ptr [ebp - 020h], 0
loc_76d1f8:
mov ecx, dword ptr [ebp - 01Ch]
mov eax, ecx
neg eax
sbb eax, eax
lea edx, [ecx + 010h]
and eax, edx
mov edx, dword ptr [ebp - 020h]
mov ebx, edx
neg ebx
sbb ebx, ebx
lea esi, [edx + 010h]
and ebx, esi
test ecx, ecx
je near ptr loc_76d304
test edx, edx
je near ptr loc_76d304
cmp dword ptr [eax], 1
jne near ptr loc_76d304
lea esi, [eax + 8]
push 3
mov edi, offset unk_877a18
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_76d304
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
add eax, 010h
mov eax, dword ptr [eax + 01Ch]
add eax, dword ptr [ebx + 01Ch]
push eax
mov dword ptr [ebp - 018h], eax
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
test eax, eax
mov dword ptr [ebp + 010h], eax
je near ptr loc_76d357
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax + 02Ch]
mov esi, dword ptr [eax + 028h]
mov edi, dword ptr [ebp + 010h]
mov edx, ecx
shr ecx, 2
rep movsd
add eax, 010h
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 01Ch]
mov edi, dword ptr [eax + 01Ch]
mov esi, dword ptr [ebx + 018h]
add edi, dword ptr [ebp + 010h]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
lea ecx, [ebp - 078h]
call near ptr ??0CTokenize@D3DXShader@@QAE@XZ
mov eax, dword ptr [ebp - 4]
lea ecx, [eax + 4]
push ecx
push eax
mov eax, dword ptr [ebp + 0Ch]
push dword ptr [eax + 024h]
add eax, 010h
push dword ptr [eax + 010h]
lea ecx, [ebp - 078h]
push dword ptr [ebp - 018h]
push dword ptr [ebp + 010h]
call near ptr ?Initialize@CTokenize@D3DXShader@@QAEJPBXIPBDIPAVCTAlloc@2@PAVCTErrors@2@@Z
test eax, eax
lea ecx, [ebp - 078h]
jl short loc_76d333
mov esi, dword ptr [ebp + 0Ch]
lea eax, [esi + 010h]
push eax
mov eax, dword ptr [ebp - 4]
push dword ptr [eax + 080h]
call near ptr ?GetToken@CTokenize@D3DXShader@@QAEJKPAUD3DXTOKEN@2@@Z
test eax, eax
jl short loc_76d330
mov eax, dword ptr [ebp - 020h]
mov ecx, dword ptr [eax + 0Ch]
mov dword ptr [esi + 0Ch], ecx
mov ecx, dword ptr [ebp - 01Ch]
and dword ptr [eax + 0Ch], 0
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
lea ecx, [ebp - 078h]
call near ptr ??1CTokenize@D3DXShader@@QAE@XZ
loc_76d304:
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
add eax, 0Ch
cmp dword ptr [eax], 0
mov dword ptr [ebp + 8], eax
jne near ptr loc_76d1da
mov ebx, dword ptr [ebp - 4]
loc_76d31b:
mov eax, dword ptr [ebx + 044h]
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebp - 8]
xor edi, edi
xor esi, esi
mov dword ptr [ebx + 044h], eax
inc edi
jmp short loc_76d35c
loc_76d330:
lea ecx, [ebp - 078h]
loc_76d333:
call near ptr ??1CTokenize@D3DXShader@@QAE@XZ
jmp short loc_76d357
loc_76d33a:
mov eax, dword ptr [ebp + 8]
push dword ptr [eax + 8]
add ebx, 4
push offset aNotEnoughActua
push 05ECh
push eax
push ebx
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
loc_76d357:
mov esi, dword ptr [ebp - 8]
xor edi, edi
loc_76d35c:
mov ecx, dword ptr [ebp - 014h]
test ecx, ecx
je short loc_76d369
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_76d369:
test esi, esi
je short loc_76d375
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_76d375:
mov eax, edi
loc_76d377:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
