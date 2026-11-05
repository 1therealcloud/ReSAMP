.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aInternalErr_18:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7899a1:near
public sub_7adfe1
public loc_7ae028
public loc_7ae048
public loc_7ae050
public loc_7ae071
public loc_7ae084
public loc_7ae08d
public loc_7ae0c0
public loc_7ae0cb
public loc_7ae0d3
public loc_7ae0de
public loc_7ae0fc
public loc_7ae114
public loc_7ae124
public loc_7ae14c
public loc_7ae153
public loc_7ae161
public loc_7ae199
public loc_7ae1d5
public loc_7ae1d8
public loc_7ae1ea
public loc_7ae1f4
public loc_7ae22d
public loc_7ae243
public loc_7ae251
public loc_7ae28b
public loc_7ae29f
public loc_7ae2a1
public loc_7ae2a4
.text segment byte public use32 'CODE'
sub_7adfe1:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 098h]
mov ecx, dword ptr [eax]
and ecx, 0FF000000h
cmp ecx, 030000000h
je short loc_7ae028
cmp ecx, 014000000h
je short loc_7ae028
cmp ecx, 015000000h
je short loc_7ae028
cmp ecx, 012000000h
je short loc_7ae028
cmp ecx, 0F3000000h
je short loc_7ae028
cmp ecx, 0F4000000h
jne short loc_7ae048
loc_7ae028:
cmp dword ptr [eax + 0Ch], 1
jne short loc_7ae048
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebx + 014h]
and dword ptr [ebp - 4], 0
mov dword ptr [ebp - 018h], eax
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax + 038h]
cmp edx, -1
jne short loc_7ae050
loc_7ae048:
xor eax, eax
inc eax
jmp near ptr loc_7ae2a1
loc_7ae050:
and dword ptr [ebp - 8], 0
push esi
mov esi, dword ptr [ebx + 018h]
mov esi, dword ptr [esi + edx*4]
cmp dword ptr [esi + 0Ch], 0
push edi
mov dword ptr [ebp - 014h], esi
jbe short loc_7ae08d
mov edi, dword ptr [esi + 010h]
mov dword ptr [ebp - 0Ch], edi
mov edi, dword ptr [esi + 0Ch]
mov dword ptr [ebp - 010h], edi
loc_7ae071:
mov edi, dword ptr [ebp - 0Ch]
mov edi, dword ptr [edi]
mov edi, dword ptr [ecx + edi*4]
mov edi, dword ptr [edi + 030h]
cmp edi, dword ptr [ebp - 8]
jbe short loc_7ae084
mov dword ptr [ebp - 8], edi
loc_7ae084:
add dword ptr [ebp - 0Ch], 4
dec dword ptr [ebp - 010h]
jne short loc_7ae071
loc_7ae08d:
mov edi, dword ptr [esi + 010h]
mov edi, dword ptr [edi]
mov edi, dword ptr [ecx + edi*4]
mov dword ptr [ebp - 010h], edi
mov edi, dword ptr [edi]
cmp edi, dword ptr [eax]
jne short loc_7ae0c0
mov edi, dword ptr [ebp - 010h]
mov edi, dword ptr [edi + 8]
cmp edi, dword ptr [eax + 8]
jne short loc_7ae0c0
mov edi, dword ptr [ebp - 010h]
mov edi, dword ptr [edi + 4]
cmp edi, dword ptr [eax + 4]
jne short loc_7ae0c0
cmp edx, dword ptr [eax + 03Ch]
je short loc_7ae0c0
mov dword ptr [ebp - 4], 1
loc_7ae0c0:
mov edi, dword ptr [ebp - 8]
cmp edi, dword ptr [ebx + 094h]
jbe short loc_7ae0d3
loc_7ae0cb:
xor eax, eax
inc eax
jmp near ptr loc_7ae29f
loc_7ae0d3:
cmp dword ptr [ebp - 4], 0
jne short loc_7ae0de
cmp edx, dword ptr [eax + 03Ch]
jne short loc_7ae0cb
loc_7ae0de:
test byte ptr [ebx + 090h], 1
je short loc_7ae0fc
cmp dword ptr [esi + 0Ch], 0
je short loc_7ae0cb
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax]
cmp eax, dword ptr [ebx + 05Ch]
je short loc_7ae0cb
loc_7ae0fc:
mov eax, dword ptr [esi]
and eax, 0FF000000h
cmp eax, 010000000h
jne short loc_7ae0cb
xor edx, edx
cmp dword ptr [esi + 4], edx
jbe short loc_7ae124
mov eax, dword ptr [esi + 8]
loc_7ae114:
mov edi, dword ptr [eax]
cmp edi, dword ptr [ebp - 018h]
jne short loc_7ae0cb
inc edx
add eax, 4
cmp edx, dword ptr [esi + 4]
jb short loc_7ae114
loc_7ae124:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 020h], 0
jne short loc_7ae0cb
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7ae14c
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
mov dword ptr [ebp - 8], edi
jmp short loc_7ae153
loc_7ae14c:
and dword ptr [ebp - 8], 0
mov edi, dword ptr [ebp - 8]
loc_7ae153:
test edi, edi
jne short loc_7ae161
mov eax, 08007000Eh
jmp near ptr loc_7ae29f
loc_7ae161:
mov eax, dword ptr [ebx + 098h]
xor ecx, ecx
cmp dword ptr [ebp - 4], ecx
push 1
setne cl
add ecx, dword ptr [esi + 0Ch]
push ecx
push dword ptr [eax + 4]
mov ecx, edi
push dword ptr [eax]
call near ptr sub_785202
test eax, eax
mov dword ptr [ebp - 018h], eax
jge short loc_7ae199
push 1
mov ecx, edi
call near ptr sub_784bd1
mov eax, dword ptr [ebp - 018h]
jmp near ptr loc_7ae29f
loc_7ae199:
mov ecx, dword ptr [esi + 0Ch]
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [edi + 010h]
shl ecx, 2
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
cmp dword ptr [ebp - 4], 0
rep movsb
je short loc_7ae1d5
mov eax, dword ptr [ebx + 098h]
mov ecx, dword ptr [eax + 010h]
mov eax, dword ptr [ebp - 014h]
mov edx, dword ptr [eax + 0Ch]
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax + 010h]
mov ecx, dword ptr [ecx]
mov dword ptr [esi + edx*4], ecx
jmp short loc_7ae1d8
loc_7ae1d5:
mov eax, dword ptr [ebp - 8]
loc_7ae1d8:
mov ecx, dword ptr [eax + 0Ch]
and dword ptr [ebp - 4], 0
test ecx, ecx
jbe short loc_7ae251
mov dword ptr [ebp - 010h], 1
loc_7ae1ea:
mov edx, dword ptr [ebp - 010h]
cmp edx, ecx
mov dword ptr [ebp - 0Ch], edx
jae short loc_7ae243
loc_7ae1f4:
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [ebp - 4]
mov esi, dword ptr [ecx + edx*4]
mov edx, dword ptr [ebx + 014h]
mov edi, dword ptr [edx + esi*4]
mov dword ptr [ebp - 018h], edi
mov edi, dword ptr [ebp - 0Ch]
lea ecx, [ecx + edi*4]
mov edi, dword ptr [ecx]
mov edx, dword ptr [edx + edi*4]
mov dword ptr [ebp - 01Ch], edi
mov edi, dword ptr [ebp - 018h]
mov edi, dword ptr [edi + 0Ch]
cmp edi, dword ptr [edx + 0Ch]
jbe short loc_7ae22d
mov edi, dword ptr [ebp - 4]
mov dword ptr [ecx], esi
mov ecx, dword ptr [eax + 010h]
mov esi, dword ptr [ebp - 01Ch]
mov dword ptr [ecx + edi*4], esi
loc_7ae22d:
mov ecx, dword ptr [ebp - 018h]
mov ecx, dword ptr [ecx + 0Ch]
cmp ecx, dword ptr [edx + 0Ch]
je short loc_7ae2a4
inc dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [eax + 0Ch]
jb short loc_7ae1f4
loc_7ae243:
inc dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 0Ch]
inc dword ptr [ebp - 010h]
cmp dword ptr [ebp - 4], ecx
jb short loc_7ae1ea
loc_7ae251:
mov edx, dword ptr [ebx + 098h]
mov ecx, dword ptr [edx + 4]
mov esi, dword ptr [edx + 8]
mov edi, dword ptr [eax + 8]
shl ecx, 2
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ecx, dword ptr [ebx + 094h]
mov edx, dword ptr [ebx + 018h]
mov ecx, dword ptr [edx + ecx*4]
test ecx, ecx
je short loc_7ae28b
push 1
call near ptr sub_784bd1
mov eax, dword ptr [ebp - 8]
loc_7ae28b:
mov ecx, dword ptr [ebx + 094h]
mov edx, dword ptr [ebx + 018h]
mov dword ptr [edx + ecx*4], eax
mov eax, dword ptr [ebp - 014h]
and dword ptr [eax], 0
xor eax, eax
loc_7ae29f:
pop edi
pop esi
loc_7ae2a1:
pop ebx
leave
ret
loc_7ae2a4:
mov eax, dword ptr [ebx + 098h]
push offset aInternalErr_18
push 012D6h
push dword ptr [eax + 034h]
push ebx
call near ptr sub_7899a1
mov ecx, dword ptr [ebp - 014h]
add esp, 010h
push 1
call near ptr sub_784bd1
mov eax, 080004005h
jmp short loc_7ae29f
.text ends
end
