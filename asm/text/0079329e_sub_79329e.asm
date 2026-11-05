.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aFloatExpected:byte
extern aStmts:byte
extern sub_782e1d:near
extern sub_7921dc:near
extern sub_79279c:near
extern sub_793237:near
public sub_79329e
public loc_7932c4
public loc_7932e2
public loc_7932fa
public loc_7932fc
public loc_79331e
public loc_793330
public loc_793347
public loc_79335a
public loc_793377
public loc_793379
public loc_79337d
public loc_793385
public loc_793387
public loc_793388
.text segment byte public use32 'CODE'
sub_79329e:
push ebp
mov ebp, esp
push ebx
push edi
mov edi, dword ptr [ebp + 0Ch]
test edi, edi
mov ebx, ecx
je short loc_7932e2
mov eax, dword ptr [edi + 018h]
imul eax, dword ptr [edi + 014h]
cmp eax, 1
jne short loc_7932c4
push dword ptr [edi + 010h]
call near ptr sub_79279c
test eax, eax
jne short loc_7932e2
loc_7932c4:
push offset aFloatExpected
push 0BCBh
add edi, 030h
push edi
push ebx
call near ptr sub_7921dc
add esp, 010h
xor eax, eax
jmp near ptr loc_793388
loc_7932e2:
push esi
push 028h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7932fa
mov ecx, eax
call near ptr sub_782e1d
mov esi, eax
jmp short loc_7932fc
loc_7932fa:
xor esi, esi
loc_7932fc:
test esi, esi
je near ptr loc_793385
mov ecx, dword ptr [ebp + 8]
test ecx, ecx
mov dword ptr [esi + 010h], 3
je short loc_79331e
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 014h], eax
je short loc_79337d
loc_79331e:
test edi, edi
je short loc_793330
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_79337d
loc_793330:
cmp dword ptr [ebp + 010h], 0
je short loc_793347
push dword ptr [ebp + 010h]
mov ecx, ebx
call near ptr sub_793237
test eax, eax
mov dword ptr [esi + 01Ch], eax
je short loc_79337d
loc_793347:
mov ecx, dword ptr [ebp + 014h]
test ecx, ecx
je short loc_79335a
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 020h], eax
je short loc_79337d
loc_79335a:
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_793377
push offset aStmts
push 0
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_793379
loc_793377:
xor eax, eax
loc_793379:
test eax, eax
jne short loc_793387
loc_79337d:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_793385:
xor eax, eax
loc_793387:
pop esi
loc_793388:
pop edi
pop ebx
pop ebp
ret 010h
.text ends
end
