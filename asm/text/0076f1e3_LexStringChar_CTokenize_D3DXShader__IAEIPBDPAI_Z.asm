.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern _isxdigit:near
extern aCharacterConti:byte
public ?LexStringChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z
public loc_76f1fb
public loc_76f231
public loc_76f287
public loc_76f28b
public loc_76f29d
public loc_76f2a1
public loc_76f2ab
public loc_76f2cc
public loc_76f2ec
public loc_76f2f9
public loc_76f2fd
public loc_76f2fe
public loc_76f303
public loc_76f30d
public loc_76f310
public loc_76f316
public loc_76f321
public loc_76f32c
public loc_76f337
public loc_76f342
public loc_76f34d
public loc_76f358
public loc_76f363
public loc_76f369
public loc_76f36e
public loc_76f373
.text segment byte public use32 'CODE'
?LexStringChar@CTokenize@D3DXShader@@IAEIPBDPAI@Z:
push ebp
mov ebp, esp
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 4]
push edi
mov edi, dword ptr [ebp + 8]
cmp edi, eax
jb short loc_76f1fb
xor eax, eax
jmp near ptr loc_76f373
loc_76f1fb:
mov cl, byte ptr [edi]
cmp cl, 05Ch
push esi
jne near ptr loc_76f363
test byte ptr [ebx + 028h], 4
jne near ptr loc_76f363
lea esi, [edi + 1]
cmp esi, eax
jb short loc_76f231
push offset aCharacterConti
push 03EFh
lea eax, [ebx + 8]
push eax
push dword ptr [ebx + 030h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_76f231:
mov cl, byte ptr [esi]
movsx eax, cl
sub eax, 061h
je near ptr loc_76f358
dec eax
je near ptr loc_76f34d
sub eax, 4
je near ptr loc_76f342
sub eax, 8
je near ptr loc_76f337
sub eax, 4
je near ptr loc_76f32c
dec eax
dec eax
je near ptr loc_76f321
dec eax
dec eax
je near ptr loc_76f316
cmp cl, 030h
jl short loc_76f2ab
cmp cl, 037h
jg short loc_76f2ab
mov ebx, dword ptr [ebx + 4]
lea eax, [esi + 3]
cmp eax, ebx
jae short loc_76f287
mov ebx, eax
loc_76f287:
xor ecx, ecx
jmp short loc_76f29d
loc_76f28b:
mov al, byte ptr [esi]
cmp al, 030h
jl short loc_76f2a1
cmp al, 037h
jg short loc_76f2a1
movsx eax, al
lea ecx, [eax + ecx*8 - 030h]
inc esi
loc_76f29d:
cmp esi, ebx
jb short loc_76f28b
loc_76f2a1:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], ecx
jmp near ptr loc_76f36e
loc_76f2ab:
cmp cl, 078h
jne short loc_76f310
lea edi, [esi + 1]
cmp edi, dword ptr [ebx + 4]
jae short loc_76f30d
movsx eax, byte ptr [edi]
push eax
call near ptr _isxdigit
test eax, eax
pop ecx
je short loc_76f30d
mov esi, edi
xor edi, edi
jmp short loc_76f2fe
loc_76f2cc:
movsx eax, byte ptr [esi]
push eax
call near ptr _isxdigit
test eax, eax
pop ecx
je short loc_76f303
mov al, byte ptr [esi]
shl edi, 4
cmp al, 061h
jl short loc_76f2ec
movsx eax, al
lea edi, [edi + eax*1 - 057h]
jmp short loc_76f2fd
loc_76f2ec:
cmp al, 041h
movsx eax, al
jl short loc_76f2f9
lea edi, [edi + eax*1 - 037h]
jmp short loc_76f2fd
loc_76f2f9:
lea edi, [edi + eax*1 - 030h]
loc_76f2fd:
inc esi
loc_76f2fe:
cmp esi, dword ptr [ebx + 4]
jb short loc_76f2cc
loc_76f303:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], edi
mov edi, dword ptr [ebp + 8]
jmp short loc_76f36e
loc_76f30d:
mov edi, dword ptr [ebp + 8]
loc_76f310:
movsx eax, byte ptr [esi]
inc esi
jmp short loc_76f369
loc_76f316:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], 0Bh
jmp short loc_76f36e
loc_76f321:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], 9
jmp short loc_76f36e
loc_76f32c:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], 0Dh
jmp short loc_76f36e
loc_76f337:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], 0Ah
jmp short loc_76f36e
loc_76f342:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], 0Ch
jmp short loc_76f36e
loc_76f34d:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], 8
jmp short loc_76f36e
loc_76f358:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], 7
jmp short loc_76f36e
loc_76f363:
movsx eax, cl
lea esi, [edi + 1]
loc_76f369:
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ecx], eax
loc_76f36e:
mov eax, esi
sub eax, edi
pop esi
loc_76f373:
pop edi
pop ebx
pop ebp
ret 8
.text ends
end
