.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aIds:byte
extern sub_798ec7:near
public sub_799085
public loc_7990ab
public loc_7990ad
public loc_7990b5
public loc_7990d1
.text segment byte public use32 'CODE'
sub_799085:
push esi
push edi
push 014h
mov edi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7990ab
push offset aIds
push 0
push dword ptr [esp + 018h]
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
mov esi, eax
jmp short loc_7990ad
loc_7990ab:
xor esi, esi
loc_7990ad:
test esi, esi
jne short loc_7990b5
xor eax, eax
jmp short loc_7990d1
loc_7990b5:
push esi
push dword ptr [esp + 010h]
mov ecx, edi
call near ptr sub_798ec7
and dword ptr [esi + 8], 0
mov edi, eax
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
mov eax, edi
loc_7990d1:
pop edi
pop esi
ret 8
.text ends
end
