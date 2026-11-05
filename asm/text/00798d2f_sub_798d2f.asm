.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern aValue:byte
extern sub_783021:near
extern sub_7831f3:near
extern sub_7931f4:near
extern sub_79753c:near
public sub_798d2f
public loc_798da4
public loc_798da6
public loc_798dc1
public loc_798dd4
public loc_798df2
public loc_798df4
public loc_798e16
public loc_798e18
public loc_798e35
public loc_798e40
public loc_798e48
public loc_798e4a
public loc_798e58
public loc_798e5a
.text segment byte public use32 'CODE'
sub_798d2f:
push ebp
mov ebp, esp
sub esp, 010h
push esi
push edi
mov edi, dword ptr [ebp + 8]
xor esi, esi
cmp edi, esi
mov dword ptr [ebp - 010h], ecx
je near ptr loc_798e58
cmp dword ptr [edi + 4], 0Ch
jne near ptr loc_798e58
mov eax, dword ptr [edi + 018h]
imul eax, dword ptr [edi + 014h]
mov dword ptr [ebp - 8], eax
shl eax, 4
push ebx
push eax
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp - 0Ch], eax
je near ptr loc_798e48
mov ecx, dword ptr [ebp - 010h]
push eax
push edi
call near ptr sub_79753c
test eax, eax
jl near ptr loc_798e48
push 050h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_798da4
lea ecx, [edi + 030h]
push ecx
push 1
push esi
push esi
push esi
push esi
mov ecx, eax
call near ptr sub_783021
mov ebx, eax
jmp short loc_798da6
loc_798da4:
xor ebx, ebx
loc_798da6:
cmp ebx, esi
je near ptr loc_798e48
mov ecx, dword ptr [edi + 010h]
cmp ecx, esi
je short loc_798dc1
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
cmp eax, esi
mov dword ptr [ebx + 010h], eax
je short loc_798e40
loc_798dc1:
and dword ptr [ebp - 4], 0
cmp dword ptr [ebp - 8], 0
lea esi, [ebx + 020h]
jbe short loc_798e35
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp + 8], eax
loc_798dd4:
push 014h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_798df2
push offset aValue
push 0
push 0
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_798df4
loc_798df2:
xor eax, eax
loc_798df4:
test eax, eax
mov dword ptr [esi], eax
je short loc_798e40
push 040h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_798e16
lea ecx, [edi + 030h]
push ecx
push dword ptr [ebp + 8]
mov ecx, eax
call near ptr sub_7831f3
jmp short loc_798e18
loc_798e16:
xor eax, eax
loc_798e18:
test eax, eax
mov ecx, dword ptr [esi]
mov dword ptr [ecx + 8], eax
je short loc_798e40
mov esi, dword ptr [esi]
add dword ptr [ebp + 8], 010h
add esi, 0Ch
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 8]
jb short loc_798dd4
loc_798e35:
mov ecx, dword ptr [ebp - 010h]
push ebx
call near ptr sub_7931f4
jmp short loc_798e4a
loc_798e40:
mov eax, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [eax]
loc_798e48:
xor ebx, ebx
loc_798e4a:
push dword ptr [ebp - 0Ch]
call near ptr _ZdlPv
pop ecx
mov eax, ebx
pop ebx
jmp short loc_798e5a
loc_798e58:
xor eax, eax
loc_798e5a:
pop edi
pop esi
leave
ret 4
.text ends
end
