.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aUsagetype:byte
extern sub_781f55:near
extern sub_7922d1:near
extern sub_793e03:near
public sub_7951e4
public loc_795209
public loc_79520b
public loc_79521e
public loc_79522c
public loc_79524e
public loc_795261
public loc_795262
.text segment byte public use32 'CODE'
sub_7951e4:
push ebx
push edi
push 014h
mov ebx, ecx
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_795209
push offset aUsagetype
push dword ptr [ebx + 010h]
mov ecx, eax
push 0
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
mov edi, eax
jmp short loc_79520b
loc_795209:
xor edi, edi
loc_79520b:
test edi, edi
jne short loc_79521e
push edi
mov ecx, ebx
call near ptr sub_7922d1
mov eax, 08007000Eh
jmp short loc_795262
loc_79521e:
cmp dword ptr [esp + 0Ch], 0
mov dword ptr [ebx + 010h], edi
jne short loc_79522c
xor eax, eax
jmp short loc_795262
loc_79522c:
push esi
push dword ptr [esp + 010h]
call near ptr sub_781f55
mov esi, eax
test esi, esi
mov dword ptr [edi + 8], esi
mov ecx, ebx
jne short loc_79524e
push eax
call near ptr sub_7922d1
mov eax, 08007000Eh
jmp short loc_795261
loc_79524e:
push dword ptr [esi + 018h]
push esi
call near ptr sub_793e03
test eax, eax
jl short loc_795261
and byte ptr [esi + 011h], 0F1h
xor eax, eax
loc_795261:
pop esi
loc_795262:
pop edi
pop ebx
ret 4
.text ends
end
