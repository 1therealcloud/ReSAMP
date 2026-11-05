.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aStmts:byte
extern sub_782e1d:near
public sub_793237
public loc_79324f
public loc_793251
public loc_79326d
public loc_79328a
public loc_79328c
public loc_793290
public loc_793298
public loc_79329a
.text segment byte public use32 'CODE'
sub_793237:
push esi
push 028h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_79324f
mov ecx, eax
call near ptr sub_782e1d
mov esi, eax
jmp short loc_793251
loc_79324f:
xor esi, esi
loc_793251:
test esi, esi
je short loc_793298
mov ecx, dword ptr [esp + 8]
and dword ptr [esi + 010h], 0
test ecx, ecx
je short loc_79326d
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [esi + 014h], eax
je short loc_793290
loc_79326d:
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_79328a
push offset aStmts
push 0
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_79328c
loc_79328a:
xor eax, eax
loc_79328c:
test eax, eax
jne short loc_79329a
loc_793290:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_793298:
xor eax, eax
loc_79329a:
pop esi
ret 4
.text ends
end
