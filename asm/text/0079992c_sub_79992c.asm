.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aSFunctionMustR:byte
extern aSVoidFunctions:byte
extern aStmts:byte
extern sub_782e1d:near
extern sub_7921dc:near
extern sub_7994a6:near
public sub_79992c
public loc_79993e
public loc_799956
public loc_799958
public loc_799985
public loc_799994
public loc_7999ab
public loc_7999c0
public loc_7999dc
public loc_7999de
public loc_7999ea
public loc_7999ec
public loc_7999ed
.text segment byte public use32 'CODE'
sub_79992c:
push ebx
push edi
mov edi, ecx
xor ebx, ebx
cmp dword ptr [edi + 014h], ebx
jne short loc_79993e
xor eax, eax
jmp near ptr loc_7999ed
loc_79993e:
push esi
push 028h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_799956
mov ecx, eax
call near ptr sub_782e1d
mov esi, eax
jmp short loc_799958
loc_799956:
xor esi, esi
loc_799958:
cmp esi, ebx
je near ptr loc_7999ea
cmp dword ptr [esp + 010h], ebx
mov dword ptr [esi + 010h], 1
mov eax, dword ptr [edi + 014h]
je short loc_799994
cmp dword ptr [eax + 020h], ebx
jne short loc_7999ab
mov eax, dword ptr [edi + 0Ch]
push dword ptr [eax + 014h]
push offset aSVoidFunctions
push 0C07h
loc_799985:
lea eax, [edi + 020h]
push eax
push edi
call near ptr sub_7921dc
add esp, 014h
jmp short loc_7999c0
loc_799994:
cmp dword ptr [eax + 020h], ebx
je short loc_7999c0
mov eax, dword ptr [edi + 0Ch]
push dword ptr [eax + 014h]
push offset aSFunctionMustR
push 0C08h
jmp short loc_799985
loc_7999ab:
push 1
push dword ptr [esp + 014h]
mov ecx, edi
push dword ptr [eax + 02Ch]
push 015h
call near ptr sub_7994a6
mov dword ptr [esi + 014h], eax
loc_7999c0:
push 014h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_7999dc
push offset aStmts
push ebx
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_7999de
loc_7999dc:
xor eax, eax
loc_7999de:
cmp eax, ebx
jne short loc_7999ec
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_7999ea:
xor eax, eax
loc_7999ec:
pop esi
loc_7999ed:
pop edi
pop ebx
ret 4
.text ends
end
