.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:near
extern _Znwj:near
extern aC_3:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern unk_862d10:byte
public sub_79d74a
public loc_79d772
public loc_79d7a2
public loc_79d7bd
public loc_79d7d1
public loc_79d7dc
public loc_79d7e8
public loc_79d7f1
public loc_79d7ff
public loc_79d817
public loc_79d81a
public loc_79d82b
public loc_79d87f
public loc_79d889
public loc_79d8f3
public loc_79d902
public loc_79d91e
public loc_79d92c
public loc_79d93a
public loc_79d93c
public loc_79d93e
.text segment byte public use32 'CODE'
sub_79d74a:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebx + 098h]
mov eax, dword ptr [ecx]
mov edx, eax
and edx, 0FF000000h
cmp edx, 011000000h
je short loc_79d772
xor eax, eax
jmp near ptr loc_79d93e
loc_79d772:
and dword ptr [ebp - 4], 0
push esi
mov esi, dword ptr [ebx + 010h]
push edi
mov edi, 0FFFFFFh
and eax, edi
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [ebx + 014h]
mov edx, dword ptr [eax]
mov edx, dword ptr [ecx + edx*4]
mov edx, dword ptr [edx]
mov edx, dword ptr [esi + edx*4]
test byte ptr [edx + 5], 1
je short loc_79d7a2
mov dword ptr [ebp - 4], 1
loc_79d7a2:
test byte ptr [ebx + 092h], 1
je short loc_79d7f1
mov edx, dword ptr [ebp - 8]
test edx, edx
jbe short loc_79d7f1
mov dword ptr [ebp - 0Ch], eax
mov dword ptr [ebp - 010h], edx
mov eax, 0200h
loc_79d7bd:
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx]
mov edx, dword ptr [ecx + edx*4]
test dword ptr [edx + 020h], eax
je short loc_79d7d1
mov dword ptr [ebp - 4], 1
loc_79d7d1:
mov esi, dword ptr [edx + 024h]
cmp esi, -1
je short loc_79d7dc
mov edx, dword ptr [ecx + esi*4]
loc_79d7dc:
test dword ptr [edx + 020h], eax
je short loc_79d7e8
mov dword ptr [ebp - 4], 1
loc_79d7e8:
add dword ptr [ebp - 0Ch], 4
dec dword ptr [ebp - 010h]
jne short loc_79d7bd
loc_79d7f1:
xor esi, esi
cmp dword ptr [ebp - 4], esi
jne short loc_79d7ff
xor eax, eax
jmp near ptr loc_79d93c
loc_79d7ff:
push 038h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_79d817
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 4], eax
jmp short loc_79d81a
loc_79d817:
mov dword ptr [ebp - 4], esi
loc_79d81a:
mov ecx, dword ptr [ebp - 4]
cmp ecx, esi
jne short loc_79d82b
mov esi, 08007000Eh
jmp near ptr loc_79d93a
loc_79d82b:
mov eax, dword ptr [ebp - 8]
push esi
push eax
lea edx, [eax + eax*1]
and eax, edi
push edx
or eax, 025000000h
push eax
call near ptr sub_785202
mov esi, eax
test esi, esi
jl near ptr loc_79d92c
mov edi, dword ptr [ebp - 4]
push dword ptr [ebx + 098h]
mov ecx, edi
call near ptr sub_7854e4
mov esi, eax
test esi, esi
jl near ptr loc_79d92c
push 4
push 1
push 0189h
push offset aC_3
mov ecx, ebx
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
cmp eax, -1
jne short loc_79d889
loc_79d87f:
mov esi, 08007000Eh
jmp near ptr loc_79d92c
loc_79d889:
fld qword ptr ds:[unk_862d10]
push ecx
push ecx
fstp qword ptr [esp]
push 0
push 0
push eax
mov ecx, ebx
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov dword ptr [ebp - 0Ch], eax
je short loc_79d87f
mov edx, dword ptr [ebx + 098h]
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [edx + 8]
mov edi, dword ptr [edi + 8]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 4]
and ecx, 3
rep movsb
mov edi, dword ptr [edx + 010h]
mov dword ptr [ebp - 010h], eax
mov ecx, eax
mov eax, dword ptr [ebx + 098h]
mov esi, dword ptr [eax + 010h]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp - 8]
test ecx, ecx
jbe short loc_79d902
loc_79d8f3:
mov esi, dword ptr [edx + 8]
mov edi, dword ptr [ebp - 0Ch]
mov dword ptr [eax + esi*1], edi
add eax, 4
dec ecx
jne short loc_79d8f3
loc_79d902:
mov ecx, dword ptr [ebx + 018h]
lea esi, [ebx + 094h]
mov eax, dword ptr [esi]
mov ecx, dword ptr [ecx + eax*4]
test ecx, ecx
je short loc_79d91e
push 1
call near ptr sub_784bd1
mov edx, dword ptr [ebp - 4]
loc_79d91e:
mov eax, dword ptr [esi]
mov ecx, dword ptr [ebx + 018h]
and dword ptr [ebp - 4], 0
mov dword ptr [ecx + eax*4], edx
xor esi, esi
loc_79d92c:
mov ecx, dword ptr [ebp - 4]
test ecx, ecx
je short loc_79d93a
push 1
call near ptr sub_784bd1
loc_79d93a:
mov eax, esi
loc_79d93c:
pop edi
pop esi
loc_79d93e:
pop ebx
leave
ret
.text ends
end
