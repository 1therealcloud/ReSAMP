.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aValue:byte
extern sub_781f55:near
extern sub_78283c:near
extern sub_783021:near
extern sub_7832c6:near
extern sub_7931f4:near
public sub_794d48
public loc_794d70
public loc_794d72
public loc_794d7d
public loc_794d9f
public loc_794da1
public loc_794dc7
public loc_794dc9
public loc_794de6
public loc_794e04
public loc_794e06
public loc_794e0a
public loc_794e16
public loc_794e23
public loc_794e24
.text segment byte public use32 'CODE'
sub_794d48:
push ebx
push ebp
push esi
push 050h
mov ebp, ecx
call near ptr _Znwj
xor ebx, ebx
cmp eax, ebx
pop ecx
je short loc_794d70
lea ecx, [ebp + 020h]
push ecx
push 1
push ebx
push ebx
push ebx
push ebx
mov ecx, eax
call near ptr sub_783021
mov esi, eax
jmp short loc_794d72
loc_794d70:
xor esi, esi
loc_794d72:
cmp esi, ebx
jne short loc_794d7d
xor eax, eax
jmp near ptr loc_794e24
loc_794d7d:
push 024h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_794d9f
push 0200h
push 1
push 1
push 014h
push 3
mov ecx, eax
call near ptr sub_78283c
jmp short loc_794da1
loc_794d9f:
xor eax, eax
loc_794da1:
cmp eax, ebx
push edi
mov dword ptr [esi + 010h], eax
je short loc_794e0a
push 040h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_794dc7
lea ecx, [ebp + 020h]
push ecx
push ebx
push 4
mov ecx, eax
call near ptr sub_7832c6
mov edi, eax
jmp short loc_794dc9
loc_794dc7:
xor edi, edi
loc_794dc9:
cmp edi, ebx
je short loc_794e0a
cmp dword ptr [esp + 014h], ebx
mov dword ptr [esi + 020h], edi
je short loc_794de6
push dword ptr [esp + 014h]
call near ptr sub_781f55
cmp eax, ebx
mov dword ptr [edi + 018h], eax
je short loc_794e0a
loc_794de6:
push 014h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_794e04
push offset aValue
push ebx
push dword ptr [esi + 020h]
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_794e06
loc_794e04:
xor eax, eax
loc_794e06:
cmp eax, ebx
jne short loc_794e16
loc_794e0a:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
xor eax, eax
jmp short loc_794e23
loc_794e16:
push esi
mov ecx, ebp
mov dword ptr [esi + 020h], eax
call near ptr sub_7931f4
mov eax, esi
loc_794e23:
pop edi
loc_794e24:
pop esi
pop ebp
pop ebx
ret 4
.text ends
end
