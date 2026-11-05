.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?SetName@CProgram@D3DXShader@@QAEJPBD@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_784b99:near
extern sub_784bb5:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_78543d:near
extern sub_7856cd:near
extern sub_78572c:near
extern sub_7b4d5c:near
extern sub_7b4da6:near
public sub_789ba9
public loc_789bc2
public loc_789c1b
public loc_789c2c
public loc_789c32
public loc_789c39
public loc_789c4a
public loc_789c50
public loc_789c57
public loc_789c68
public loc_789c6e
public loc_789ca8
public loc_789cd7
public loc_789d06
public loc_789d6a
public loc_789d7f
public loc_789d81
public loc_789dae
public loc_789db5
public loc_789dca
public loc_789dcc
public loc_789df1
public loc_789df8
public loc_789e0d
public loc_789e0f
public loc_789e34
public loc_789e4f
public loc_789e55
.text segment byte public use32 'CODE'
sub_789ba9:
push ebx
mov ebx, dword ptr [esp + 8]
push esi
push edi
xor edi, edi
cmp ebx, edi
mov esi, ecx
jne short loc_789bc2
mov eax, 080004005h
jmp near ptr loc_789e4f
loc_789bc2:
cmp dword ptr [esi + 4], edi
mov eax, dword ptr [ebx + 028h]
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [esi + 02Ch], eax
mov eax, dword ptr [ebx + 030h]
mov dword ptr [esi + 030h], eax
mov eax, dword ptr [ebx + 034h]
mov dword ptr [esi + 034h], eax
mov eax, dword ptr [ebx + 03Ch]
mov dword ptr [esi + 03Ch], eax
mov eax, dword ptr [ebx + 040h]
mov dword ptr [esi + 040h], eax
mov eax, dword ptr [ebx + 04Ch]
mov dword ptr [esi + 04Ch], eax
mov eax, dword ptr [ebx + 050h]
mov dword ptr [esi + 050h], eax
mov eax, dword ptr [ebx + 054h]
mov dword ptr [esi + 054h], eax
mov eax, dword ptr [ebx + 058h]
mov dword ptr [esi + 058h], eax
mov eax, dword ptr [ebx + 05Ch]
mov dword ptr [esi + 05Ch], eax
mov eax, dword ptr [ebx + 060h]
mov dword ptr [esi + 060h], eax
mov eax, dword ptr [ebx + 064h]
mov dword ptr [esi + 064h], eax
mov eax, dword ptr [ebx + 068h]
mov dword ptr [esi + 068h], eax
jbe short loc_789c32
loc_789c1b:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je short loc_789c2c
push 1
call near ptr sub_784b99
loc_789c2c:
inc edi
cmp edi, dword ptr [esi + 4]
jb short loc_789c1b
loc_789c32:
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_789c50
loc_789c39:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je short loc_789c4a
push 1
call near ptr sub_784bb5
loc_789c4a:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_789c39
loc_789c50:
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe short loc_789c6e
loc_789c57:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + edi*4]
test ecx, ecx
je short loc_789c68
push 1
call near ptr sub_784bd1
loc_789c68:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_789c57
loc_789c6e:
xor eax, eax
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [ebx + 4]
cmp eax, dword ptr [esi + 01Ch]
jbe short loc_789ca8
push dword ptr [esi + 010h]
call near ptr _ZdlPv
mov eax, dword ptr [ebx + 01Ch]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
pop ecx
mov dword ptr [esi + 010h], eax
je near ptr loc_789e55
mov eax, dword ptr [ebx + 01Ch]
mov dword ptr [esi + 01Ch], eax
loc_789ca8:
mov eax, dword ptr [ebx + 8]
cmp eax, dword ptr [esi + 020h]
jbe short loc_789cd7
push dword ptr [esi + 014h]
call near ptr _ZdlPv
mov eax, dword ptr [ebx + 020h]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
pop ecx
mov dword ptr [esi + 014h], eax
je near ptr loc_789e55
mov eax, dword ptr [ebx + 020h]
mov dword ptr [esi + 020h], eax
loc_789cd7:
mov eax, dword ptr [ebx + 0Ch]
cmp eax, dword ptr [esi + 024h]
jbe short loc_789d06
push dword ptr [esi + 018h]
call near ptr _ZdlPv
mov eax, dword ptr [ebx + 024h]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
pop ecx
mov dword ptr [esi + 018h], eax
je near ptr loc_789e55
mov eax, dword ptr [ebx + 024h]
mov dword ptr [esi + 024h], eax
loc_789d06:
mov eax, dword ptr [ebx + 4]
mov edi, dword ptr [esi + 010h]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [esi + 4]
shl ecx, 2
mov edx, ecx
shr ecx, 2
mov dword ptr [esi + 8], eax
mov eax, dword ptr [ebx + 0Ch]
mov dword ptr [esi + 0Ch], eax
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [esi + 014h]
shl ecx, 2
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov ecx, dword ptr [esi + 0Ch]
mov edi, dword ptr [esi + 018h]
shl ecx, 2
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor edi, edi
cmp dword ptr [esi + 4], edi
jbe short loc_789dae
loc_789d6a:
push 034h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_789d7f
mov ecx, eax
call near ptr sub_7b4d5c
jmp short loc_789d81
loc_789d7f:
xor eax, eax
loc_789d81:
test eax, eax
mov ecx, dword ptr [esi + 010h]
mov dword ptr [ecx + edi*4], eax
je near ptr loc_789e55
mov eax, dword ptr [ebx + 010h]
push dword ptr [eax + edi*4]
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + edi*4]
call near ptr sub_7b4da6
test eax, eax
jl near ptr loc_789e4f
inc edi
cmp edi, dword ptr [esi + 4]
jb short loc_789d6a
loc_789dae:
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_789df1
loc_789db5:
push 060h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_789dca
mov ecx, eax
call near ptr sub_7856cd
jmp short loc_789dcc
loc_789dca:
xor eax, eax
loc_789dcc:
test eax, eax
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + edi*4], eax
je short loc_789e55
mov eax, dword ptr [ebx + 014h]
push dword ptr [eax + edi*4]
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [eax + edi*4]
call near ptr sub_78572c
test eax, eax
jl short loc_789e4f
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_789db5
loc_789df1:
xor edi, edi
cmp dword ptr [esi + 0Ch], edi
jbe short loc_789e34
loc_789df8:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_789e0d
mov ecx, eax
call near ptr sub_7851ab
jmp short loc_789e0f
loc_789e0d:
xor eax, eax
loc_789e0f:
test eax, eax
mov ecx, dword ptr [esi + 018h]
mov dword ptr [ecx + edi*4], eax
je short loc_789e55
mov eax, dword ptr [ebx + 018h]
push dword ptr [eax + edi*4]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [eax + edi*4]
call near ptr sub_78543d
test eax, eax
jl short loc_789e4f
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_789df8
loc_789e34:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
test eax, eax
jl short loc_789e4f
push dword ptr [ebx + 048h]
mov ecx, esi
call near ptr ?SetName@CProgram@D3DXShader@@QAEJPBD@Z
test eax, eax
jl short loc_789e4f
xor eax, eax
loc_789e4f:
pop edi
pop esi
pop ebx
ret 4
loc_789e55:
mov eax, 08007000Eh
jmp short loc_789e4f
.text ends
end
