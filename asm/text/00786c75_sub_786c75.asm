.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7851ab:near
extern sub_7851da:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_785f7c:near
extern unk_859ef8:byte
public sub_786c75
public loc_786d22
public loc_786d31
public loc_786d3e
public loc_786d41
public loc_786d4d
public loc_786d6c
public loc_786d8d
public loc_786d95
public loc_786dcf
public loc_786e19
public loc_786e9c
public loc_786eb0
public loc_786ece
public loc_786ed0
public loc_786ed7
public loc_786f6c
public loc_786f7e
public loc_786fab
public loc_786ffe
public loc_787015
public loc_78708f
public loc_787092
public loc_78709a
public loc_7870b9
public loc_7870c5
public loc_7870d4
public loc_7870fb
public loc_78714e
public loc_787151
public loc_787161
public loc_787184
public loc_78718e
public loc_7871b1
public loc_7871b8
public loc_7871bd
public loc_78720c
.text segment byte public use32 'CODE'
sub_786c75:
push ebp
mov ebp, esp
sub esp, 064h
mov edx, dword ptr [ebp + 014h]
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 014h]
mov edx, dword ptr [eax + edx*4]
mov edx, dword ptr [edx + 01Ch]
mov ecx, dword ptr [ebp + 010h]
mov ecx, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ecx + 01Ch]
push esi
mov esi, dword ptr [ebp + 018h]
mov esi, dword ptr [eax + esi*4]
mov esi, dword ptr [esi + 01Ch]
push edi
mov edi, dword ptr [ebp + 0Ch]
mov edi, dword ptr [eax + edi*4]
mov dword ptr [ebp + 014h], edx
mov edx, dword ptr [eax + edx*4]
mov dword ptr [ebp - 8], edx
mov edx, dword ptr [eax + esi*4]
mov dword ptr [ebp + 018h], esi
mov esi, dword ptr [edi + 018h]
mov dword ptr [ebp + 010h], ecx
mov ecx, dword ptr [eax + ecx*4]
mov eax, esi
and eax, 040h
mov dword ptr [ebp - 014h], eax
mov eax, dword ptr [edi]
mov dword ptr [ebp - 4], ebx
mov ebx, dword ptr [ebx + 010h]
mov eax, dword ptr [ebx + eax*4]
test byte ptr [eax + 4], 1
mov dword ptr [ebp - 024h], ecx
mov dword ptr [ebp - 028h], edx
je near ptr loc_786ece
mov ebx, dword ptr [ebp - 8]
mov eax, dword ptr [ebx + 018h]
and eax, dword ptr [edx + 018h]
and eax, dword ptr [ecx + 018h]
and eax, 020h
or eax, esi
test eax, 0E000000h
mov dword ptr [edi + 018h], eax
jne short loc_786d4d
mov esi, dword ptr [ebp + 8]
mov esi, dword ptr [esi]
and esi, 0FF000000h
cmp esi, 050000000h
jne short loc_786d4d
mov esi, dword ptr [ebx + 018h]
or esi, dword ptr [edx + 018h]
test esi, 08000000h
je short loc_786d22
or eax, 08000000h
jmp short loc_786d3e
loc_786d22:
test esi, 04000000h
je short loc_786d31
or eax, 04000000h
jmp short loc_786d3e
loc_786d31:
test esi, 02000000h
je short loc_786d41
or eax, 02000000h
loc_786d3e:
mov dword ptr [edi + 018h], eax
loc_786d41:
mov eax, dword ptr [ebx + 018h]
and eax, dword ptr [edx + 018h]
and eax, 01Fh
or dword ptr [edi + 018h], eax
loc_786d4d:
mov eax, dword ptr [ebx + 018h]
or eax, dword ptr [edx + 018h]
test al, 040h
je short loc_786d6c
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
and eax, 0FF000000h
cmp eax, 050000000h
jne short loc_786d6c
or dword ptr [edi + 018h], 040h
loc_786d6c:
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
and eax, 0FF000000h
cmp eax, 050000000h
jne near ptr loc_786ece
cmp dword ptr [ebp - 014h], 0
jne short loc_786d95
test byte ptr [ecx + 018h], 4
je short loc_786d95
loc_786d8d:
mov eax, dword ptr [ebp + 014h]
jmp near ptr loc_787092
loc_786d95:
mov eax, dword ptr [ebp - 4]
mov ebx, dword ptr [eax + 010h]
mov eax, dword ptr [ecx]
mov eax, dword ptr [ebx + eax*4]
mov eax, dword ptr [eax + 4]
test al, al
mov dword ptr [ebp - 018h], eax
jns short loc_786dcf
cmp dword ptr [ecx + 4], -1
jne short loc_786dcf
fld qword ptr [ecx + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 1
mov eax, dword ptr [ebp + 014h]
je near ptr loc_787092
mov eax, dword ptr [ebp + 018h]
jmp near ptr loc_787092
loc_786dcf:
mov eax, dword ptr [ebp + 014h]
cmp eax, dword ptr [ebp + 018h]
je near ptr loc_787092
mov eax, dword ptr [ebp - 8]
mov esi, dword ptr [eax]
mov esi, dword ptr [ebx + esi*4]
mov esi, dword ptr [esi + 4]
and esi, 080h
mov dword ptr [ebp - 01Ch], esi
je short loc_786e19
cmp dword ptr [eax + 4], -1
jne short loc_786e19
mov esi, dword ptr [edx]
mov esi, dword ptr [ebx + esi*4]
test byte ptr [esi + 4], 080h
je short loc_786e19
cmp dword ptr [edx + 4], -1
jne short loc_786e19
fld qword ptr [eax + 010h]
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jnp near ptr loc_786d8d
loc_786e19:
cmp dword ptr [ebp - 014h], 0
jne near ptr loc_786ece
mov eax, dword ptr [ecx + 4]
cmp eax, -1
jne near ptr loc_786ed7
test byte ptr [ebp - 018h], 2
je near ptr loc_786ed7
mov esi, dword ptr [ebp - 4]
mov eax, dword ptr [ecx + 02Ch]
mov esi, dword ptr [esi + 018h]
mov esi, dword ptr [esi + eax*4]
mov eax, dword ptr [esi]
and eax, 0FF000000h
cmp eax, 011000000h
jne near ptr loc_786ed7
cmp dword ptr [ebp - 01Ch], 0
je short loc_786ed7
mov eax, dword ptr [ebp - 8]
cmp dword ptr [eax + 4], -1
jne short loc_786ed7
fldz
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp short loc_786ed7
mov eax, dword ptr [edx]
mov eax, dword ptr [ebx + eax*4]
test byte ptr [eax + 4], 080h
je short loc_786ed7
cmp dword ptr [edx + 4], -1
jne short loc_786ed7
fld1
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jp short loc_786ed7
xor ebx, ebx
cmp dword ptr [esi + 0Ch], ebx
jbe short loc_786eb0
mov eax, dword ptr [esi + 010h]
mov dword ptr [ebp - 0Ch], eax
loc_786e9c:
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax]
cmp eax, dword ptr [ebp + 010h]
je short loc_786eb0
add dword ptr [ebp - 0Ch], 4
inc ebx
cmp ebx, dword ptr [esi + 0Ch]
jb short loc_786e9c
loc_786eb0:
mov esi, dword ptr [esi + 8]
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 014h]
mov esi, dword ptr [esi + ebx*4]
mov esi, dword ptr [eax + esi*4]
mov esi, dword ptr [esi + 01Ch]
mov eax, dword ptr [eax + esi*4]
test byte ptr [eax + 018h], 1
je short loc_786ed7
mov dword ptr [edi + 01Ch], esi
loc_786ece:
xor eax, eax
loc_786ed0:
pop edi
pop esi
pop ebx
leave
ret 014h
loc_786ed7:
cmp dword ptr [ecx + 4], -1
jne short loc_786ece
test byte ptr [ebp - 018h], 2
je near ptr loc_787015
mov ebx, dword ptr [ebp - 4]
mov eax, dword ptr [ecx + 02Ch]
mov esi, dword ptr [ebx + 018h]
mov esi, dword ptr [esi + eax*4]
mov eax, dword ptr [esi]
and eax, 0FF000000h
cmp eax, 025000000h
jne near ptr loc_787015
cmp dword ptr [ebp - 01Ch], 0
je near ptr loc_787015
mov eax, dword ptr [ebp - 8]
cmp dword ptr [eax + 4], -1
jne near ptr loc_787015
fldz
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp near ptr loc_787015
mov eax, dword ptr [edx]
mov dword ptr [ebp - 014h], eax
mov eax, dword ptr [ebx + 010h]
mov ebx, dword ptr [ebp - 014h]
mov eax, dword ptr [eax + ebx*4]
test byte ptr [eax + 4], 080h
je near ptr loc_787015
cmp dword ptr [edx + 4], -1
jne near ptr loc_787015
fld1
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jp near ptr loc_787015
mov ecx, dword ptr [esi + 0Ch]
and dword ptr [ebp - 0Ch], 0
test ecx, ecx
jbe short loc_786f7e
mov eax, dword ptr [esi + 010h]
loc_786f6c:
mov edx, dword ptr [eax]
cmp edx, dword ptr [ebp + 010h]
je short loc_786f7e
inc dword ptr [ebp - 0Ch]
add eax, 4
cmp dword ptr [ebp - 0Ch], ecx
jb short loc_786f6c
loc_786f7e:
mov eax, dword ptr [esi + 8]
mov ebx, dword ptr [ebp - 0Ch]
and dword ptr [ebp - 014h], 0
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [edx + 014h]
mov esi, ecx
shl esi, 2
mov dword ptr [ebp - 020h], esi
lea ebx, [eax + ebx*4]
mov esi, ecx
neg esi
mov dword ptr [ebp - 010h], ebx
mov ebx, dword ptr [ebp - 0Ch]
shl esi, 2
add ebx, ecx
lea ecx, [eax + ebx*4]
loc_786fab:
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax]
mov eax, dword ptr [edx + eax*4]
mov ebx, dword ptr [ecx]
mov eax, dword ptr [eax + 01Ch]
mov ebx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [ebx + 01Ch]
mov ebx, dword ptr [edx + ebx*4]
mov dword ptr [ebp - 02Ch], eax
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 018h], 1
mov dword ptr [ebp - 0Ch], ebx
je short loc_786ffe
mov eax, dword ptr [ebp - 4]
mov ebx, dword ptr [ebx]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + ebx*4]
test byte ptr [eax + 4], 080h
je short loc_786ffe
mov eax, dword ptr [ebp - 0Ch]
cmp dword ptr [eax + 4], -1
jne short loc_786ffe
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859ef8]
fnstsw ax
test ah, 5
jnp near ptr loc_78708f
loc_786ffe:
mov eax, dword ptr [ebp - 020h]
inc dword ptr [ebp - 014h]
add dword ptr [ebp - 010h], eax
add ecx, esi
cmp dword ptr [ebp - 014h], 2
jb short loc_786fab
mov ecx, dword ptr [ebp - 024h]
mov edx, dword ptr [ebp - 028h]
loc_787015:
cmp dword ptr [ecx + 4], -1
jne near ptr loc_786ece
test byte ptr [ebp - 018h], 2
je near ptr loc_786ece
mov ebx, dword ptr [ebp - 4]
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ecx + 02Ch]
mov edi, dword ptr [eax + ecx*4]
mov eax, dword ptr [edi]
and eax, 0FF000000h
cmp eax, 024000000h
jne near ptr loc_786ece
or dword ptr [ebp - 018h], 0FFFFFFFFh
cmp dword ptr [ebp - 01Ch], 0
je short loc_7870b9
mov ecx, dword ptr [ebp - 8]
cmp dword ptr [ecx + 4], -1
jne short loc_7870b9
mov esi, dword ptr [edx]
mov eax, dword ptr [ebx + 010h]
mov eax, dword ptr [eax + esi*4]
test byte ptr [eax + 4], 080h
je short loc_7870b9
cmp dword ptr [edx + 4], -1
jne short loc_7870b9
fldz
fcomp qword ptr [ecx + 010h]
fnstsw ax
test ah, 044h
jp short loc_78709a
fld1
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jp short loc_78709a
mov dword ptr [ebp - 018h], 022000001h
jmp short loc_7870b9
loc_78708f:
mov eax, dword ptr [ebp - 02Ch]
loc_787092:
mov dword ptr [edi + 01Ch], eax
jmp near ptr loc_786ece
loc_78709a:
fld1
fcomp qword ptr [ecx + 010h]
fnstsw ax
test ah, 044h
jp short loc_7870b9
fldz
fcomp qword ptr [edx + 010h]
fnstsw ax
test ah, 044h
jp short loc_7870b9
mov dword ptr [ebp - 018h], 023000001h
loc_7870b9:
mov ecx, dword ptr [edi + 0Ch]
xor esi, esi
test ecx, ecx
jbe short loc_7870d4
mov eax, dword ptr [edi + 010h]
loc_7870c5:
mov edx, dword ptr [eax]
cmp edx, dword ptr [ebp + 010h]
je short loc_7870d4
inc esi
add eax, 4
cmp esi, ecx
jb short loc_7870c5
loc_7870d4:
mov eax, dword ptr [edi + 8]
and dword ptr [ebp + 010h], 0
mov edx, dword ptr [ebx + 014h]
mov edi, ecx
shl edi, 2
mov dword ptr [ebp - 028h], edi
mov edi, ecx
neg edi
shl edi, 2
lea ebx, [eax + esi*4]
add ecx, esi
lea eax, [eax + ecx*4]
mov dword ptr [ebp - 014h], ebx
mov dword ptr [ebp - 010h], eax
loc_7870fb:
mov ecx, dword ptr [ebx]
mov ecx, dword ptr [edx + ecx*4]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ecx + 01Ch]
mov eax, dword ptr [edx + eax*4]
mov esi, dword ptr [eax + 01Ch]
mov dword ptr [ebp - 01Ch], ecx
mov ecx, dword ptr [edx + esi*4]
cmp dword ptr [ecx + 4], -1
jne short loc_78718e
mov eax, dword ptr [ebp - 4]
mov ebx, dword ptr [ecx]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + ebx*4]
test byte ptr [eax + 4], 2
je short loc_78718e
mov eax, dword ptr [ecx + 02Ch]
mov ecx, dword ptr [ebp - 4]
mov ecx, dword ptr [ecx + 018h]
mov ecx, dword ptr [ecx + eax*4]
mov eax, dword ptr [ecx]
and eax, 0FF000000h
cmp eax, 011000000h
jne short loc_78718e
xor eax, eax
cmp dword ptr [ecx + 0Ch], eax
jbe short loc_787161
mov ebx, dword ptr [ecx + 010h]
jmp short loc_787151
loc_78714e:
mov ebx, dword ptr [ebp - 02Ch]
loc_787151:
cmp dword ptr [ebx], esi
je short loc_787161
inc eax
add ebx, 4
cmp eax, dword ptr [ecx + 0Ch]
mov dword ptr [ebp - 02Ch], ebx
jb short loc_78714e
loc_787161:
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + eax*4]
mov ebx, dword ptr [ebp - 018h]
cmp ebx, -1
mov eax, dword ptr [edx + eax*4]
mov esi, dword ptr [eax + 01Ch]
jne short loc_7871bd
mov eax, dword ptr [ebp + 014h]
cmp eax, esi
jne short loc_787184
mov ecx, dword ptr [ebp + 018h]
cmp ecx, dword ptr [ebp - 01Ch]
je short loc_7871b1
loc_787184:
cmp eax, dword ptr [ebp - 01Ch]
jne short loc_78718e
cmp dword ptr [ebp + 018h], esi
je short loc_7871b8
loc_78718e:
mov ebx, dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 010h]
add ebx, dword ptr [ebp - 028h]
inc dword ptr [ebp + 010h]
add eax, edi
cmp dword ptr [ebp + 010h], 2
mov dword ptr [ebp - 014h], ebx
mov dword ptr [ebp - 010h], eax
jb near ptr loc_7870fb
jmp near ptr loc_786ece
loc_7871b1:
mov ebx, 020000001h
jmp short loc_7871bd
loc_7871b8:
mov ebx, 021000001h
loc_7871bd:
lea ecx, [ebp - 064h]
call near ptr sub_7851ab
push 0
push 1
push 2
push ebx
lea ecx, [ebp - 064h]
call near ptr sub_785202
test eax, eax
jl short loc_78720c
push dword ptr [ebp + 8]
lea ecx, [ebp - 064h]
call near ptr sub_7854e4
test eax, eax
jl short loc_78720c
mov ecx, dword ptr [ebp - 054h]
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ecx], eax
mov ecx, dword ptr [ebp - 01Ch]
mov edx, dword ptr [ebp - 05Ch]
push esi
push ecx
mov dword ptr [edx], ecx
mov edx, dword ptr [ebp - 05Ch]
mov ecx, dword ptr [ebp - 4]
push eax
lea eax, [ebp - 064h]
push eax
mov dword ptr [edx + 4], esi
call near ptr sub_785f7c
loc_78720c:
lea ecx, [ebp - 064h]
mov esi, eax
call near ptr sub_7851da
mov eax, esi
jmp near ptr loc_786ed0
.text ends
end
