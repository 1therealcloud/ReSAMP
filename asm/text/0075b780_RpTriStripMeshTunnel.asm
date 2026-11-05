.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _pow:near
extern sub_75bb20:near
extern sub_75bb50:near
extern sub_75bb80:near
extern sub_75bc80:near
extern unk_858b8c:byte
public _RpTriStripMeshTunnel
public loc_75b81a
public loc_75b82f
public loc_75b853
public loc_75b869
public loc_75b86b
public loc_75b87e
public loc_75b896
public loc_75b8ca
public loc_75b8d0
public loc_75b8ea
public loc_75b923
public loc_75b92c
public loc_75b934
public loc_75b95d
public loc_75b981
public loc_75b98d
public loc_75b999
public loc_75b9a8
public loc_75b9c3
public loc_75b9cd
public loc_75b9e8
public loc_75b9fb
public loc_75ba56
public loc_75ba81
public loc_75ba89
public loc_75baa3
public loc_75baa5
public loc_75badb
public loc_75baf6
public loc_75bb11
.text segment byte public use32 'CODE'
_RpTriStripMeshTunnel:
sub esp, 030h
push edi
mov edi, dword ptr [esp + 03Ch]
mov eax, dword ptr [edi + 4]
test eax, eax
je near ptr loc_75bb11
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
lea eax, [eax*8 + 014h]
push 010502h
push eax
call dword ptr [ecx + 0134h]
mov esi, eax
push 010502h
lea eax, [esi + 010h]
mov dword ptr [esi + 8], eax
mov edx, dword ptr [edi + 4]
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 1
lea eax, [eax + edx*4]
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [edi + 4]
mov edx, dword ptr ds:[_RwEngineInstance]
lea ecx, [eax + eax*8]
shl ecx, 2
push ecx
call dword ptr [edx + 0134h]
fld dword ptr [edi]
add esp, 8
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 028h], 0
fstp qword ptr [esp]
push 03F50624Dh
push 0E0000000h
call near ptr _pow
fstp dword ptr [esp + 03Ch]
add esp, 010h
loc_75b81a:
mov eax, dword ptr [esp + 044h]
add eax, 4
mov ecx, dword ptr [eax]
cmp ecx, eax
mov dword ptr [esp + 010h], ecx
je near ptr loc_75b9fb
loc_75b82f:
mov ecx, dword ptr [esi + 0Ch]
mov edx, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 018h]
xor ebx, ebx
mov dword ptr [ecx], edx
mov eax, dword ptr [esi + 0Ch]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jbe near ptr loc_75b9cd
mov ebp, 01Ch
loc_75b853:
mov ecx, dword ptr [eax + ebp*1]
mov edx, dword ptr [ecx + 01Ch]
test edx, edx
jne short loc_75b87e
mov edx, dword ptr [ecx + 010h]
cmp eax, edx
jne short loc_75b869
mov eax, dword ptr [ecx + 014h]
jmp short loc_75b86b
loc_75b869:
mov eax, edx
loc_75b86b:
test eax, eax
je short loc_75b87e
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], eax
mov dword ptr [edi + 8], 1
add edi, 0Ch
loc_75b87e:
mov ecx, dword ptr [esi + 0Ch]
inc ebx
add ebp, 4
mov eax, dword ptr [ecx]
cmp ebx, dword ptr [eax + 018h]
jb short loc_75b853
cmp dword ptr [esp + 018h], edi
jae near ptr loc_75b9cd
loc_75b896:
mov eax, dword ptr [edi - 4]
mov edx, dword ptr [esi + 8]
sub edi, 0Ch
mov dword ptr [esi], eax
mov ecx, dword ptr [edi]
mov dword ptr [edx + eax*4 - 4], ecx
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edi + 4]
mov dword ptr [eax + edx*4], ecx
mov ecx, dword ptr [esi]
mov eax, ecx
and eax, 1
mov dword ptr [esp + 028h], eax
je short loc_75b8ca
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + ecx*4]
cmp dword ptr [eax], 0
je short loc_75b934
loc_75b8ca:
xor eax, eax
test ecx, ecx
jbe short loc_75b8ea
loc_75b8d0:
mov ecx, dword ptr [esi + 8]
xor edx, edx
mov ecx, dword ptr [ecx + eax*4]
mov ebx, dword ptr [ecx + 01Ch]
test ebx, ebx
sete dl
mov dword ptr [ecx + 01Ch], edx
mov ecx, dword ptr [esi]
inc eax
cmp eax, ecx
jb short loc_75b8d0
loc_75b8ea:
push esi
call near ptr sub_75bb80
mov ebx, eax
add esp, 4
test ebx, ebx
je short loc_75b923
cmp dword ptr [esi], 2
jb short loc_75b923
mov ebp, dword ptr [esp + 048h]
push ebp
push esi
call near ptr sub_75bc80
push esi
mov ebx, eax
call near ptr sub_75bb20
push ebp
push esi
call near ptr sub_75bc80
add esp, 014h
cmp ebx, eax
sbb ebx, ebx
neg ebx
jmp short loc_75b92c
loc_75b923:
push esi
call near ptr sub_75bb20
add esp, 4
loc_75b92c:
test ebx, ebx
jne near ptr loc_75b9e8
loc_75b934:
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
cmp eax, ecx
jae near ptr loc_75b9c3
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 024h], 0
mov ebp, dword ptr [ecx + eax*4]
mov eax, dword ptr [ebp + 018h]
test eax, eax
jbe short loc_75b9c3
lea edx, [ebp + 01Ch]
mov dword ptr [esp + 01Ch], edx
loc_75b95d:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 028h]
mov ebx, dword ptr [eax]
cmp ecx, dword ptr [ebx + 01Ch]
jne short loc_75b9a8
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 8]
cmp ebx, dword ptr [eax + edx*4 - 4]
je short loc_75b9a8
mov edx, dword ptr [ebx + 010h]
cmp ebp, edx
jne short loc_75b981
mov edx, dword ptr [ebx + 014h]
loc_75b981:
test edx, edx
mov dword ptr [edi + 4], edx
je short loc_75b9a8
mov ecx, dword ptr [esi + 0Ch]
xor eax, eax
loc_75b98d:
cmp edx, dword ptr [ecx]
je short loc_75b999
inc eax
add ecx, 4
cmp eax, dword ptr [esi]
jbe short loc_75b98d
loc_75b999:
mov ecx, dword ptr [esi]
cmp eax, ecx
jbe short loc_75b9a8
inc ecx
mov dword ptr [edi], ebx
mov dword ptr [edi + 8], ecx
add edi, 0Ch
loc_75b9a8:
mov eax, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 01Ch]
mov ecx, dword ptr [ebp + 018h]
inc eax
add edx, 4
cmp eax, ecx
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 01Ch], edx
jb short loc_75b95d
loc_75b9c3:
cmp dword ptr [esp + 018h], edi
jb near ptr loc_75b896
loc_75b9cd:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 044h]
mov eax, dword ptr [ecx]
lea ecx, [edx + 4]
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jne near ptr loc_75b82f
jmp short loc_75b9fb
loc_75b9e8:
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 010h]
add eax, 4
cmp ecx, eax
jne near ptr loc_75ba81
loc_75b9fb:
mov ecx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 044h]
xor eax, eax
mov dword ptr [esp + 030h], ecx
mov edx, dword ptr [edi]
mov dword ptr [esp + 034h], eax
fild qword ptr [esp + 030h]
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 03Ch], eax
mov ecx, dword ptr [esi + 4]
mov dword ptr [esp + 014h], eax
fidiv dword ptr [esp + 038h]
inc ecx
mov dword ptr [esi + 4], ecx
fld dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858b8c]
faddp st(1), st(0)
fstp dword ptr [esp + 020h]
fld dword ptr [esp + 020h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 5
jnp short loc_75ba56
mov eax, dword ptr [esp + 048h]
cmp ecx, dword ptr [eax + 4]
jb near ptr loc_75b81a
loc_75ba56:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov edx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [edx + 0138h]
add esp, 8
mov eax, edi
pop esi
pop ebp
pop ebx
pop edi
add esp, 030h
ret
loc_75ba81:
mov ecx, dword ptr [esi]
xor eax, eax
test ecx, ecx
jbe short loc_75baa3
loc_75ba89:
mov ecx, dword ptr [esi + 8]
xor edx, edx
mov ecx, dword ptr [ecx + eax*4]
mov edi, dword ptr [ecx + 01Ch]
test edi, edi
sete dl
mov dword ptr [ecx + 01Ch], edx
mov ecx, dword ptr [esi]
inc eax
cmp eax, ecx
jb short loc_75ba89
loc_75baa3:
xor ebx, ebx
loc_75baa5:
mov eax, dword ptr [esi + 0Ch]
mov edi, dword ptr [eax + ebx*4]
push edi
call near ptr sub_75bb50
mov ecx, dword ptr [edi]
add esp, 4
test ecx, ecx
je short loc_75badb
cmp eax, 1
jbe short loc_75baf6
mov edx, dword ptr [edi + 4]
mov dword ptr [edx], ecx
mov eax, dword ptr [edi]
mov ecx, dword ptr [edi + 4]
mov dword ptr [eax + 4], ecx
mov dword ptr [edi + 4], 0
mov dword ptr [edi], 0
jmp short loc_75baf6
loc_75badb:
cmp eax, 2
jae short loc_75baf6
mov edx, dword ptr [esp + 044h]
mov ecx, dword ptr [edx + 4]
lea eax, [edx + 4]
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], eax
mov edx, dword ptr [eax]
mov dword ptr [edx + 4], edi
mov dword ptr [eax], edi
loc_75baf6:
mov eax, dword ptr [esi]
inc ebx
cmp ebx, eax
jbe short loc_75baa5
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi], 0
inc eax
mov dword ptr [esp + 014h], eax
jmp near ptr loc_75b81a
loc_75bb11:
mov eax, dword ptr [esp + 038h]
pop edi
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
