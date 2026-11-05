.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern sub_7857fd:near
extern sub_785847:near
extern sub_7858e9:near
extern sub_78937f:near
extern sub_789901:near
public sub_78a332
public loc_78a367
public loc_78a374
public loc_78a39a
public loc_78a3a0
public loc_78a3bc
public loc_78a3bf
public loc_78a40b
public loc_78a42a
public loc_78a42d
public loc_78a43c
public loc_78a45e
public loc_78a462
public loc_78a46b
public loc_78a486
public loc_78a4df
public loc_78a50e
public loc_78a515
public loc_78a538
public loc_78a547
.text segment byte public use32 'CODE'
sub_78a332:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
push edi
xor edi, edi
mov esi, ecx
mov dword ptr [ebp - 014h], edi
call near ptr sub_78937f
mov eax, dword ptr [esi + 8]
shl eax, 2
push eax
call near ptr _Znwj
mov ebx, eax
cmp ebx, edi
pop ecx
mov dword ptr [ebp - 010h], ebx
jne short loc_78a367
mov eax, 08007000Eh
jmp near ptr loc_78a547
loc_78a367:
xor eax, eax
cmp dword ptr [esi + 8], edi
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 8], edi
jbe short loc_78a3a0
loc_78a374:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ecx + 01Ch], eax
mov ecx, dword ptr [ecx]
mov edx, dword ptr [esi + 010h]
mov edi, dword ptr [edx + ecx*4]
mov ecx, dword ptr [edi + 4]
test cl, cl
jns short loc_78a39a
test ch, 2
jne short loc_78a39a
mov ecx, dword ptr [ebp - 4]
inc dword ptr [ebp - 4]
mov dword ptr [ebx + ecx*4], eax
loc_78a39a:
inc eax
cmp eax, dword ptr [esi + 8]
jb short loc_78a374
loc_78a3a0:
push esi
push dword ptr [ebp - 4]
push ebx
push offset sub_7857fd
call near ptr sub_7858e9
xor eax, eax
inc eax
cmp dword ptr [ebp - 4], eax
mov dword ptr [ebp - 0Ch], eax
jbe short loc_78a42d
jmp short loc_78a3bf
loc_78a3bc:
mov ebx, dword ptr [ebp - 010h]
loc_78a3bf:
mov eax, dword ptr [ebp - 0Ch]
shl eax, 2
lea edi, [eax + ebx*1]
mov ecx, dword ptr [edi]
lea ebx, [eax + ebx*1 - 4]
mov eax, dword ptr [esi + 014h]
push esi
push ecx
mov ecx, dword ptr [ebx]
mov eax, dword ptr [eax + ecx*4]
push dword ptr [eax + 01Ch]
call near ptr sub_7857fd
test eax, eax
jne short loc_78a40b
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [edi]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [esi + 04Ch]
mov dword ptr [eax], ecx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [edi]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [ebp - 8], 1
loc_78a40b:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp - 4]
jb short loc_78a3bc
cmp dword ptr [ebp - 8], 0
je short loc_78a42a
mov ecx, esi
call near ptr sub_789901
mov dword ptr [ebp - 014h], 1
loc_78a42a:
mov ebx, dword ptr [ebp - 010h]
loc_78a42d:
xor eax, eax
xor edi, edi
cmp dword ptr [esi + 8], eax
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 8], eax
jbe short loc_78a46b
loc_78a43c:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ecx + 01Ch], eax
mov ecx, dword ptr [ecx]
cmp dword ptr [esi + 04Ch], ecx
je short loc_78a462
mov edx, dword ptr [esi + 010h]
mov ecx, dword ptr [edx + ecx*4]
test byte ptr [ecx + 4], 020h
jne short loc_78a45e
cmp dword ptr [esi + 040h], 0
je short loc_78a462
loc_78a45e:
mov dword ptr [ebx + edi*4], eax
inc edi
loc_78a462:
inc eax
cmp eax, dword ptr [esi + 8]
jb short loc_78a43c
mov dword ptr [ebp - 4], edi
loc_78a46b:
push esi
push edi
push ebx
push offset sub_785847
call near ptr sub_7858e9
xor eax, eax
inc eax
cmp edi, eax
mov dword ptr [ebp - 0Ch], eax
jbe near ptr loc_78a538
loc_78a486:
mov edi, dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 014h]
shl edi, 2
mov ecx, dword ptr [edi + ebx*1]
push esi
push ecx
mov dword ptr [ebp - 010h], ecx
lea edi, [edi + ebx*1 - 4]
mov ecx, dword ptr [edi]
mov eax, dword ptr [eax + ecx*4]
push dword ptr [eax + 01Ch]
call near ptr sub_785847
test eax, eax
jne short loc_78a515
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 04Ch]
mov dword ptr [eax], ecx
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edi]
mov ecx, dword ptr [edx + ecx*4]
mov ecx, dword ptr [ecx + 01Ch]
mov dword ptr [eax + 01Ch], ecx
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [eax + 044h]
cmp edx, dword ptr [ecx + 044h]
jbe short loc_78a4df
mov dword ptr [ecx + 044h], edx
mov edx, dword ptr [eax + 048h]
mov dword ptr [ecx + 048h], edx
loc_78a4df:
mov edx, dword ptr [ecx + 018h]
mov edi, dword ptr [eax + 018h]
and edx, 0E000000h
and edi, 0E000000h
cmp edi, edx
jbe short loc_78a50e
mov edx, dword ptr [ecx + 018h]
and edx, 0F1FFFFFFh
mov dword ptr [ecx + 018h], edx
mov eax, dword ptr [eax + 018h]
and eax, 0E000000h
or eax, edx
mov dword ptr [ecx + 018h], eax
loc_78a50e:
mov dword ptr [ebp - 8], 1
loc_78a515:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp - 4]
jb near ptr loc_78a486
cmp dword ptr [ebp - 8], 0
je short loc_78a538
mov ecx, esi
call near ptr sub_789901
mov dword ptr [ebp - 014h], 1
loc_78a538:
push ebx
call near ptr _ZdlPv
xor eax, eax
cmp dword ptr [ebp - 014h], eax
pop ecx
sete al
loc_78a547:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
