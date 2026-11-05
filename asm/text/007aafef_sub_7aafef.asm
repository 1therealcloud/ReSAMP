.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aInternalErr_18:byte
extern aInternalErrorD:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7899a1:near
extern unk_85a310:byte
public sub_7aafef
public loc_7ab016
public loc_7ab032
public loc_7ab070
public loc_7ab0d7
public loc_7ab0e6
public loc_7ab0ee
public loc_7ab0fc
public loc_7ab105
public loc_7ab141
public loc_7ab14f
public loc_7ab15d
public loc_7ab163
public loc_7ab176
public loc_7ab187
public loc_7ab18e
public loc_7ab191
public loc_7ab19d
public loc_7ab1d7
public loc_7ab1f5
public loc_7ab206
public loc_7ab20b
public loc_7ab20e
public loc_7ab24a
public loc_7ab24d
public loc_7ab267
public loc_7ab29b
public loc_7ab2a9
public loc_7ab2b2
public loc_7ab2be
public loc_7ab2ca
public loc_7ab2cf
public loc_7ab2d8
public loc_7ab2e9
public loc_7ab2fa
public loc_7ab30f
public loc_7ab327
public loc_7ab32a
public loc_7ab32c
public loc_7ab32f
public loc_7ab346
public loc_7ab348
public loc_7ab356
public loc_7ab378
public loc_7ab37f
public loc_7ab39b
public loc_7ab3b8
public loc_7ab3c8
public loc_7ab3dc
public loc_7ab3ec
public loc_7ab3f2
public loc_7ab3f8
public loc_7ab407
public loc_7ab41b
public loc_7ab439
public loc_7ab445
public loc_7ab44c
public loc_7ab466
public loc_7ab478
public loc_7ab482
public loc_7ab4b2
public loc_7ab4c8
public loc_7ab4d6
public loc_7ab4df
public loc_7ab4f0
public loc_7ab4f6
public loc_7ab513
public loc_7ab52f
public loc_7ab553
public loc_7ab563
public loc_7ab57c
public loc_7ab58e
public loc_7ab5b7
public loc_7ab5c3
public loc_7ab5c6
public loc_7ab5dd
.text segment byte public use32 'CODE'
sub_7aafef:
push ebp
mov ebp, esp
sub esp, 04Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax]
and ecx, 0FFFFFFh
mov dword ptr [ebp - 014h], esi
mov dword ptr [ebp - 0Ch], ecx
jne short loc_7ab016
xor eax, eax
inc eax
jmp near ptr loc_7ab32c
loc_7ab016:
mov eax, dword ptr [eax + 4]
xor edx, edx
div ecx
and dword ptr [ebp - 034h], 0
push ebx
push edi
test eax, eax
mov dword ptr [ebp - 03Ch], eax
jbe near ptr loc_7ab327
and dword ptr [ebp - 030h], 0
loc_7ab032:
or ebx, 0FFFFFFFFh
mov eax, ebx
lea edi, [ebp - 04Ch]
stosd
stosd
xor ecx, ecx
cmp dword ptr [ebp - 0Ch], ecx
stosd
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 028h], ecx
mov dword ptr [ebp - 018h], ecx
mov dword ptr [ebp - 020h], ecx
mov dword ptr [ebp - 024h], ecx
stosd
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 8], ebx
jbe near ptr loc_7ab19d
mov eax, dword ptr [esi + 098h]
mov edi, dword ptr [eax + 8]
mov eax, dword ptr [ebp - 0Ch]
add edi, dword ptr [ebp - 030h]
mov dword ptr [ebp - 02Ch], eax
loc_7ab070:
mov ecx, dword ptr [edi]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
mov edx, dword ptr [eax + 0Ch]
sub edx, 0
je near ptr loc_7ab176
dec edx
je near ptr loc_7ab163
dec edx
je short loc_7ab105
dec edx
jne near ptr loc_7ab191
mov eax, dword ptr [eax + 02Ch]
mov dword ptr [ebp - 8], ecx
mov ecx, dword ptr [ebp - 4]
or dword ptr [ebp + ecx*4 - 04Ch], 0FFFFFFFFh
cmp eax, -1
je near ptr loc_7ab18e
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + eax*4]
mov eax, dword ptr [edx]
mov ecx, eax
and ecx, 0FF000000h
cmp ecx, 010000000h
mov dword ptr [ebp - 024h], edx
jne short loc_7ab0fc
xor ecx, ecx
and eax, 0FFFFFFh
jbe near ptr loc_7ab18e
mov edx, dword ptr [edx + 010h]
loc_7ab0d7:
mov ebx, dword ptr [edx]
cmp ebx, dword ptr [ebp - 8]
je short loc_7ab0ee
inc ecx
add edx, 4
cmp ecx, eax
jb short loc_7ab0d7
loc_7ab0e6:
mov ebx, dword ptr [ebp - 010h]
jmp near ptr loc_7ab18e
loc_7ab0ee:
mov eax, dword ptr [ebp - 024h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 8], eax
jmp short loc_7ab0e6
loc_7ab0fc:
and dword ptr [ebp - 024h], 0
jmp near ptr loc_7ab18e
loc_7ab105:
mov eax, dword ptr [eax + 02Ch]
mov ebx, ecx
mov ecx, dword ptr [ebp - 4]
or dword ptr [ebp + ecx*4 - 04Ch], 0FFFFFFFFh
cmp eax, -1
mov dword ptr [ebp - 010h], ebx
je short loc_7ab18e
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + eax*4]
mov eax, dword ptr [edx]
mov ecx, eax
and ecx, 0FF000000h
cmp ecx, 010000000h
mov dword ptr [ebp - 020h], edx
jne short loc_7ab15d
xor ecx, ecx
and eax, 0FFFFFFh
jbe short loc_7ab18e
mov edx, dword ptr [edx + 010h]
loc_7ab141:
cmp dword ptr [edx], ebx
je short loc_7ab14f
inc ecx
add edx, 4
cmp ecx, eax
jb short loc_7ab141
jmp short loc_7ab18e
loc_7ab14f:
mov eax, dword ptr [ebp - 020h]
mov eax, dword ptr [eax + 8]
mov ebx, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 010h], ebx
jmp short loc_7ab18e
loc_7ab15d:
and dword ptr [ebp - 020h], 0
jmp short loc_7ab18e
loc_7ab163:
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
je short loc_7ab191
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 018h], ecx
jmp short loc_7ab187
loc_7ab176:
mov eax, dword ptr [eax + 02Ch]
cmp eax, -1
je short loc_7ab191
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 028h], ecx
loc_7ab187:
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ebp + ecx*4 - 04Ch], eax
loc_7ab18e:
inc dword ptr [ebp - 4]
loc_7ab191:
add edi, 4
dec dword ptr [ebp - 02Ch]
jne near ptr loc_7ab070
loc_7ab19d:
mov eax, dword ptr [ebp - 0Ch]
cmp dword ptr [ebp - 4], eax
jne near ptr loc_7ab30f
cmp dword ptr [ebp - 4], 1
jbe near ptr loc_7ab30f
xor edx, edx
cmp dword ptr [ebp - 018h], edx
je short loc_7ab20e
mov eax, dword ptr [ebp - 018h]
cmp dword ptr [eax], 025000001h
jne short loc_7ab20b
cmp ebx, -1
je short loc_7ab1d7
mov eax, dword ptr [eax + 8]
cmp ebx, dword ptr [eax]
je short loc_7ab1d7
cmp ebx, dword ptr [eax + 4]
je short loc_7ab1d7
inc edx
loc_7ab1d7:
cmp dword ptr [ebp - 8], -1
je short loc_7ab20e
mov eax, dword ptr [ebp - 018h]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [eax]
cmp dword ptr [ebp - 8], ecx
je short loc_7ab1f5
mov edi, dword ptr [ebp - 8]
cmp edi, dword ptr [eax + 4]
je short loc_7ab1f5
xor edx, edx
inc edx
loc_7ab1f5:
cmp ebx, -1
je short loc_7ab20e
cmp dword ptr [ebp - 8], ebx
je short loc_7ab206
cmp ecx, dword ptr [eax + 4]
jne short loc_7ab20e
jmp short loc_7ab20b
loc_7ab206:
cmp ecx, dword ptr [eax + 4]
je short loc_7ab20e
loc_7ab20b:
xor edx, edx
inc edx
loc_7ab20e:
mov eax, dword ptr [ebp - 028h]
test eax, eax
je short loc_7ab24d
cmp dword ptr [eax], 010000001h
jne near ptr loc_7ab30f
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax]
mov edi, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + ecx*4]
test byte ptr [ecx + 4], 080h
je short loc_7ab24a
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_85a310]
fnstsw ax
test ah, 044h
jnp short loc_7ab24d
loc_7ab24a:
xor edx, edx
inc edx
loc_7ab24d:
test edx, edx
jne near ptr loc_7ab30f
mov eax, dword ptr [ebp - 0Ch]
and dword ptr [ebp - 028h], edx
cmp dword ptr [ebp - 4], edx
mov dword ptr [ebp - 01Ch], eax
jbe near ptr loc_7ab30f
loc_7ab267:
mov eax, dword ptr [ebp - 028h]
mov ebx, dword ptr [ebp + eax*4 - 04Ch]
cmp ebx, -1
je short loc_7ab2e9
cmp dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 02Ch], 1
jbe short loc_7ab2fa
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [esi + 014h]
mov edi, dword ptr [esi + 094h]
add eax, dword ptr [ebp - 030h]
mov dword ptr [ebp - 038h], ecx
loc_7ab29b:
mov ecx, dword ptr [eax]
mov ecx, dword ptr [edx + ecx*4]
cmp dword ptr [ecx + 034h], edi
jae short loc_7ab2a9
and dword ptr [ebp - 02Ch], 0
loc_7ab2a9:
cmp dword ptr [ecx + 030h], ebx
jbe short loc_7ab2b2
and dword ptr [ebp - 02Ch], 0
loc_7ab2b2:
cmp dword ptr [ebp - 020h], 0
jne short loc_7ab2be
cmp dword ptr [ecx + 0Ch], 2
je short loc_7ab2ca
loc_7ab2be:
cmp dword ptr [ebp - 024h], 0
jne short loc_7ab2cf
cmp dword ptr [ecx + 0Ch], 3
jne short loc_7ab2cf
loc_7ab2ca:
dec dword ptr [ebp - 01Ch]
jmp short loc_7ab2d8
loc_7ab2cf:
cmp dword ptr [ecx + 038h], ebx
jae short loc_7ab2d8
and dword ptr [ebp - 02Ch], 0
loc_7ab2d8:
add eax, 4
dec dword ptr [ebp - 038h]
jne short loc_7ab29b
cmp dword ptr [ebp - 02Ch], 0
mov esi, dword ptr [ebp - 014h]
jne short loc_7ab2fa
loc_7ab2e9:
inc dword ptr [ebp - 028h]
mov eax, dword ptr [ebp - 028h]
cmp eax, dword ptr [ebp - 4]
jb near ptr loc_7ab267
jmp short loc_7ab30f
loc_7ab2fa:
mov eax, dword ptr [ebp - 028h]
mov eax, dword ptr [ebp + eax*4 - 04Ch]
cmp eax, -1
mov dword ptr [ebp - 038h], eax
je short loc_7ab30f
cmp dword ptr [ebp - 01Ch], 2
jae short loc_7ab32f
loc_7ab30f:
mov eax, dword ptr [ebp - 0Ch]
inc dword ptr [ebp - 034h]
shl eax, 2
add dword ptr [ebp - 030h], eax
mov eax, dword ptr [ebp - 034h]
cmp eax, dword ptr [ebp - 03Ch]
jb near ptr loc_7ab032
loc_7ab327:
xor eax, eax
inc eax
loc_7ab32a:
pop edi
pop ebx
loc_7ab32c:
pop esi
leave
ret
loc_7ab32f:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7ab346
mov ecx, eax
call near ptr sub_7851ab
mov ebx, eax
jmp short loc_7ab348
loc_7ab346:
xor ebx, ebx
loc_7ab348:
test ebx, ebx
mov dword ptr [ebp - 02Ch], ebx
jne short loc_7ab356
mov eax, 08007000Eh
jmp short loc_7ab32a
loc_7ab356:
mov edi, dword ptr [ebp - 01Ch]
push 0
push edi
lea eax, [edi + edi*1]
push eax
mov eax, edi
and eax, 0FFFFFFh
or eax, 0FB000000h
push eax
mov ecx, ebx
call near ptr sub_785202
test eax, eax
jge short loc_7ab37f
loc_7ab378:
mov edi, eax
jmp near ptr loc_7ab553
loc_7ab37f:
push dword ptr [esi + 098h]
mov ecx, ebx
call near ptr sub_7854e4
test eax, eax
jl short loc_7ab378
xor ecx, ecx
test edi, edi
jbe short loc_7ab407
mov eax, edi
shl eax, 2
loc_7ab39b:
mov edx, dword ptr [ebp - 018h]
test edx, edx
je short loc_7ab3b8
mov edx, dword ptr [edx + 8]
mov edx, dword ptr [edx]
mov edi, dword ptr [ebx + 8]
mov dword ptr [edi + ecx*4], edx
mov edx, dword ptr [ebp - 018h]
mov edx, dword ptr [edx + 8]
mov edx, dword ptr [edx + 4]
jmp short loc_7ab3f8
loc_7ab3b8:
mov edx, dword ptr [ebp - 8]
cmp edx, -1
jne short loc_7ab3ec
mov edx, dword ptr [ebp - 010h]
cmp edx, -1
jne short loc_7ab3f2
loc_7ab3c8:
mov eax, dword ptr [esi + 098h]
push offset aInternalErrorD
push 012D9h
push dword ptr [eax + 034h]
push esi
loc_7ab3dc:
call near ptr sub_7899a1
xor edi, edi
add esp, 010h
inc edi
jmp near ptr loc_7ab553
loc_7ab3ec:
cmp dword ptr [ebp - 010h], -1
jne short loc_7ab3c8
loc_7ab3f2:
mov edi, dword ptr [ebx + 8]
mov dword ptr [edi + ecx*4], edx
loc_7ab3f8:
mov edi, dword ptr [ebx + 8]
mov dword ptr [eax + edi*1], edx
inc ecx
add eax, 4
cmp ecx, dword ptr [ebp - 01Ch]
jb short loc_7ab39b
loc_7ab407:
xor edi, edi
cmp dword ptr [ebp - 0Ch], edi
mov dword ptr [ebp - 030h], edi
jbe short loc_7ab466
mov edx, dword ptr [ebp - 034h]
imul edx, dword ptr [ebp - 03Ch]
shl edx, 2
loc_7ab41b:
cmp dword ptr [ebp - 020h], 0
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [edx + eax*1]
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
jne short loc_7ab439
cmp dword ptr [ecx + 0Ch], 2
je short loc_7ab44c
loc_7ab439:
cmp dword ptr [ebp - 024h], 0
jne short loc_7ab445
cmp dword ptr [ecx + 0Ch], 3
je short loc_7ab44c
loc_7ab445:
mov ecx, dword ptr [ebx + 010h]
mov dword ptr [ecx + edi*4], eax
inc edi
loc_7ab44c:
cmp edi, dword ptr [ebp - 01Ch]
ja near ptr loc_7ab513
inc dword ptr [ebp - 030h]
mov eax, dword ptr [ebp - 030h]
mov esi, dword ptr [ebp - 014h]
add edx, 4
cmp eax, dword ptr [ebp - 0Ch]
jb short loc_7ab41b
loc_7ab466:
mov eax, dword ptr [ebx + 0Ch]
and dword ptr [ebp - 028h], 0
test eax, eax
jbe short loc_7ab4d6
mov dword ptr [ebp - 030h], 1
loc_7ab478:
mov ecx, dword ptr [ebp - 030h]
cmp ecx, eax
mov dword ptr [ebp - 034h], ecx
jae short loc_7ab4c8
loc_7ab482:
mov eax, dword ptr [ebx + 010h]
mov ecx, dword ptr [ebp - 028h]
mov edx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov esi, dword ptr [ebp - 034h]
mov edi, dword ptr [ecx + edx*4]
mov ebx, dword ptr [edi + 0Ch]
lea eax, [eax + esi*4]
mov esi, dword ptr [eax]
mov ecx, dword ptr [ecx + esi*4]
cmp ebx, dword ptr [ecx + 0Ch]
mov ebx, dword ptr [ebp - 02Ch]
jbe short loc_7ab4b2
mov dword ptr [eax], edx
mov eax, dword ptr [ebx + 010h]
mov edx, dword ptr [ebp - 028h]
mov dword ptr [eax + edx*4], esi
loc_7ab4b2:
mov eax, dword ptr [edi + 0Ch]
cmp eax, dword ptr [ecx + 0Ch]
je short loc_7ab52f
inc dword ptr [ebp - 034h]
mov eax, dword ptr [ebp - 034h]
cmp eax, dword ptr [ebx + 0Ch]
mov esi, dword ptr [ebp - 014h]
jb short loc_7ab482
loc_7ab4c8:
inc dword ptr [ebp - 028h]
mov eax, dword ptr [ebx + 0Ch]
inc dword ptr [ebp - 030h]
cmp dword ptr [ebp - 028h], eax
jb short loc_7ab478
loc_7ab4d6:
xor edx, edx
xor ecx, ecx
cmp dword ptr [ebp - 4], edx
jbe short loc_7ab4f6
loc_7ab4df:
mov eax, dword ptr [ebp + ecx*4 - 04Ch]
cmp eax, -1
je short loc_7ab4f0
mov edi, dword ptr [esi + 018h]
mov eax, dword ptr [edi + eax*4]
mov dword ptr [eax], edx
loc_7ab4f0:
inc ecx
cmp ecx, dword ptr [ebp - 4]
jb short loc_7ab4df
loc_7ab4f6:
mov edi, dword ptr [ebp - 020h]
cmp edi, edx
mov ecx, 010000002h
je near ptr loc_7ab58e
mov eax, dword ptr [edi]
cmp eax, 010000001h
jne short loc_7ab563
mov dword ptr [edi], edx
jmp short loc_7ab58e
loc_7ab513:
mov eax, dword ptr [ebp - 014h]
mov ecx, dword ptr [eax + 098h]
push offset aInternalErrorD
push 012DAh
push dword ptr [ecx + 034h]
push eax
jmp near ptr loc_7ab3dc
loc_7ab52f:
mov eax, dword ptr [ebp - 014h]
mov ecx, dword ptr [eax + 098h]
push offset aInternalErr_18
push 012DBh
push dword ptr [ecx + 034h]
push eax
call near ptr sub_7899a1
add esp, 010h
mov edi, 080004005h
loc_7ab553:
push 1
mov ecx, ebx
call near ptr sub_784bd1
mov eax, edi
jmp near ptr loc_7ab32a
loc_7ab563:
cmp eax, ecx
jne short loc_7ab58e
mov eax, dword ptr [edi + 8]
mov edx, dword ptr [eax]
cmp edx, dword ptr [ebp - 010h]
jne short loc_7ab57c
mov edx, dword ptr [eax + 4]
cmp edx, dword ptr [ebp - 8]
jne short loc_7ab57c
and dword ptr [edi], 0
loc_7ab57c:
mov edx, dword ptr [eax + 4]
cmp edx, dword ptr [ebp - 010h]
jne short loc_7ab58e
mov eax, dword ptr [eax]
cmp eax, dword ptr [ebp - 8]
jne short loc_7ab58e
and dword ptr [edi], 0
loc_7ab58e:
mov edx, dword ptr [ebp - 024h]
test edx, edx
je short loc_7ab5c6
mov eax, dword ptr [edx]
cmp eax, 010000001h
je short loc_7ab5c3
cmp eax, ecx
jne short loc_7ab5c6
mov eax, dword ptr [edx + 8]
mov ecx, dword ptr [ebp - 010h]
cmp dword ptr [eax], ecx
jne short loc_7ab5b7
mov edi, dword ptr [eax + 4]
cmp edi, dword ptr [ebp - 8]
jne short loc_7ab5b7
and dword ptr [edx], 0
loc_7ab5b7:
cmp dword ptr [eax + 4], ecx
jne short loc_7ab5c6
mov ecx, dword ptr [ebp - 8]
cmp dword ptr [eax], ecx
jne short loc_7ab5c6
loc_7ab5c3:
and dword ptr [edx], 0
loc_7ab5c6:
mov edi, dword ptr [ebp - 038h]
mov eax, dword ptr [esi + 018h]
shl edi, 2
mov ecx, dword ptr [edi + eax*1]
test ecx, ecx
je short loc_7ab5dd
push 1
call near ptr sub_784bd1
loc_7ab5dd:
mov eax, dword ptr [esi + 018h]
mov dword ptr [edi + eax*1], ebx
xor eax, eax
jmp near ptr loc_7ab32a
.text ends
end
