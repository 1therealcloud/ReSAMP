.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aFloatExpected:byte
extern aStmts:byte
extern sub_781f55:near
extern sub_782e1d:near
extern sub_7921dc:near
extern sub_79279c:near
extern sub_793005:near
extern sub_7930de:near
extern sub_79753c:near
public sub_797d66
public loc_797de0
public loc_797deb
public loc_797e02
public loc_797e04
public loc_797e30
public loc_797e43
public loc_797e60
public loc_797e62
public loc_797e66
public loc_797e70
public loc_797e87
public loc_797e89
.text segment byte public use32 'CODE'
sub_797d66:
push ebp
mov ebp, esp
sub esp, 018h
push esi
push edi
mov edi, dword ptr [ebp + 8]
test edi, edi
mov esi, ecx
je near ptr loc_797e87
mov eax, dword ptr [edi + 018h]
imul eax, dword ptr [edi + 014h]
cmp eax, 1
jne near ptr loc_797e70
push dword ptr [edi + 010h]
call near ptr sub_79279c
test eax, eax
je near ptr loc_797e70
push edi
mov ecx, esi
call near ptr sub_7930de
test eax, eax
je short loc_797deb
lea eax, [ebp - 018h]
push eax
push edi
mov ecx, esi
call near ptr sub_79753c
test eax, eax
jl short loc_797deb
lea eax, [edi + 030h]
push eax
lea eax, [ebp - 018h]
push eax
lea eax, [ebp - 8]
push eax
mov ecx, esi
call near ptr sub_793005
test eax, eax
jl short loc_797deb
fldz
fcomp qword ptr [ebp - 8]
fnstsw ax
test ah, 044h
mov eax, dword ptr [ebp + 0Ch]
jp short loc_797de0
mov eax, dword ptr [ebp + 010h]
loc_797de0:
push eax
call near ptr sub_781f55
jmp near ptr loc_797e89
loc_797deb:
push 028h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_797e02
mov ecx, eax
call near ptr sub_782e1d
mov esi, eax
jmp short loc_797e04
loc_797e02:
xor esi, esi
loc_797e04:
test esi, esi
je short loc_797e87
mov dword ptr [esi + 010h], 2
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_797e66
mov ecx, dword ptr [ebp + 0Ch]
test ecx, ecx
je short loc_797e30
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 020h], eax
je short loc_797e66
loc_797e30:
mov ecx, dword ptr [ebp + 010h]
test ecx, ecx
je short loc_797e43
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 024h], eax
je short loc_797e66
loc_797e43:
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_797e60
push offset aStmts
push 0
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_797e62
loc_797e60:
xor eax, eax
loc_797e62:
test eax, eax
jne short loc_797e89
loc_797e66:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
jmp short loc_797e87
loc_797e70:
push offset aFloatExpected
push 0BCBh
add edi, 030h
push edi
push esi
call near ptr sub_7921dc
add esp, 010h
loc_797e87:
xor eax, eax
loc_797e89:
pop edi
pop esi
leave
ret 0Ch
.text ends
end
