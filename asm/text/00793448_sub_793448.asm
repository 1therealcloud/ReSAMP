.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z:near
extern ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z:near
extern _Znwj:near
extern __snprintf:near
extern aUS:byte
extern aU_1:byte
public sub_793448
public loc_7934ad
public loc_7934b1
public loc_7934de
public loc_7934ec
public loc_793514
public loc_793516
public loc_79351d
.text segment byte public use32 'CODE'
sub_793448:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
mov dword ptr [ebp - 4], ecx
je near ptr loc_793514
cmp dword ptr [edi + 4], 2
jne near ptr loc_793514
cmp dword ptr [edi + 010h], 2
jne near ptr loc_793514
mov esi, dword ptr [ebp + 0Ch]
test esi, esi
je near ptr loc_793514
cmp dword ptr [esi + 4], 2
jne near ptr loc_793514
lea ebx, [esi + 010h]
cmp dword ptr [ebx], 9
jne near ptr loc_793514
push 030h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7934ad
push ebx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
mov dword ptr [ebp + 8], eax
jmp short loc_7934b1
loc_7934ad:
and dword ptr [ebp + 8], 0
loc_7934b1:
cmp dword ptr [ebp + 8], 0
je short loc_793514
mov edi, dword ptr [edi + 018h]
mov ebx, dword ptr [esi + 018h]
push edi
push offset aU_1
lea eax, [ebp - 014h]
push 010h
push eax
mov dword ptr [ebp + 0Ch], edi
call near ptr __snprintf
lea eax, [ebp - 014h]
add esp, 010h
and byte ptr [ebp - 5], 0
lea ecx, [eax + 1]
loc_7934de:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_7934de
sub eax, ecx
mov ecx, ebx
lea esi, [ecx + 1]
loc_7934ec:
mov dl, byte ptr [ecx]
inc ecx
test dl, dl
jne short loc_7934ec
sub ecx, esi
lea edi, [ecx + eax*1 + 1]
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 4]
push edi
call near ptr ?Alloc@CTAlloc@D3DXShader@@QAEPAXI@Z
mov esi, eax
test esi, esi
jne short loc_79351d
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_793514:
xor eax, eax
loc_793516:
pop edi
pop esi
pop ebx
leave
ret 8
loc_79351d:
push ebx
push dword ptr [ebp + 0Ch]
push offset aUS
push edi
push esi
call near ptr __snprintf
mov eax, dword ptr [ebp + 8]
add esp, 014h
and byte ptr [esi + edi*1 - 1], 0
mov dword ptr [eax + 018h], esi
jmp short loc_793516
.text ends
end
