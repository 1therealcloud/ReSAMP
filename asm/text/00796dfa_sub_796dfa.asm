.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aValue:byte
extern sub_781f55:near
extern sub_783021:near
extern sub_783344:near
extern sub_7925f1:near
extern sub_7931f4:near
extern sub_79665b:near
public sub_796dfa
public loc_796e4b
public loc_796e69
public loc_796e6b
public loc_796e7d
public loc_796e9d
public loc_796e9f
public loc_796ec0
public loc_796ede
public loc_796ee0
public loc_796ee4
public loc_796eec
public loc_796ef0
public loc_796efc
public loc_796f0d
public loc_796f13
public loc_796f15
.text segment byte public use32 'CODE'
sub_796dfa:
push ebp
mov ebp, esp
push ecx
push ecx
mov eax, dword ptr [ebp + 8]
push edi
xor edi, edi
cmp eax, edi
mov dword ptr [ebp - 8], ecx
mov dword ptr [ebp - 4], edi
je near ptr loc_796f13
cmp dword ptr [eax + 4], 2
jne near ptr loc_796f13
push ebx
mov ebx, dword ptr [ebp + 0Ch]
cmp ebx, edi
push esi
lea esi, [eax + 010h]
mov dword ptr [ebp + 8], esi
jne short loc_796e4b
push edi
lea eax, [ebp - 4]
push eax
push 1
push dword ptr [ecx + 0Ch]
push edi
push edi
push esi
push 1
call near ptr sub_79665b
test eax, eax
mov ebx, dword ptr [ebp - 4]
jne near ptr loc_796eec
loc_796e4b:
push 050h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_796e69
push esi
push 1
push edi
push edi
push edi
push edi
mov ecx, eax
call near ptr sub_783021
mov esi, eax
jmp short loc_796e6b
loc_796e69:
xor esi, esi
loc_796e6b:
cmp esi, edi
je short loc_796eec
mov ecx, dword ptr [ebx + 024h]
cmp ecx, edi
je short loc_796e7d
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
jmp short loc_796e9f
loc_796e7d:
push 040h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_796e9d
push dword ptr [ebp + 8]
mov ecx, eax
push dword ptr [ebx + 014h]
push dword ptr [ebx + 010h]
push 6
call near ptr sub_783344
jmp short loc_796e9f
loc_796e9d:
xor eax, eax
loc_796e9f:
cmp eax, edi
mov dword ptr [esi + 020h], eax
je short loc_796ee4
push dword ptr [ebx + 020h]
call near ptr sub_781f55
cmp dword ptr [ebp + 0Ch], edi
mov dword ptr [esi + 010h], eax
je short loc_796ec0
mov ecx, dword ptr [ebp - 8]
push edi
push eax
call near ptr sub_7925f1
loc_796ec0:
push 014h
call near ptr _Znwj
cmp eax, edi
pop ecx
je short loc_796ede
push offset aValue
push edi
push dword ptr [esi + 020h]
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_796ee0
loc_796ede:
xor eax, eax
loc_796ee0:
cmp eax, edi
jne short loc_796ef0
loc_796ee4:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_796eec:
xor esi, esi
jmp short loc_796efc
loc_796ef0:
mov ecx, dword ptr [ebp - 8]
push esi
mov dword ptr [esi + 020h], eax
call near ptr sub_7931f4
loc_796efc:
cmp dword ptr [ebp + 0Ch], edi
jne short loc_796f0d
cmp ebx, edi
je short loc_796f0d
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
loc_796f0d:
mov eax, esi
pop esi
pop ebx
jmp short loc_796f15
loc_796f13:
xor eax, eax
loc_796f15:
pop edi
leave
ret 8
.text ends
end
