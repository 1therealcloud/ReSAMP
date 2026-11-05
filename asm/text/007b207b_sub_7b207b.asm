.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern aCannotMatchLer:byte
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_789a10:near
extern sub_7aeeca:near
public sub_7b207b
public loc_7b2123
public loc_7b2129
public loc_7b213c
public loc_7b2195
public loc_7b21b5
public loc_7b21b7
public loc_7b2298
public loc_7b22a4
public loc_7b22ae
public loc_7b22b1
public loc_7b22c1
public loc_7b22ff
public loc_7b2308
public loc_7b230e
public loc_7b2329
public loc_7b232c
public loc_7b2331
public loc_7b2338
public loc_7b2352
public loc_7b2386
public loc_7b239d
.text segment byte public use32 'CODE'
sub_7b207b:
push ebp
mov ebp, esp
sub esp, 03Ch
push ebx
push esi
push edi
mov ebx, ecx
mov edi, dword ptr [ebx + 098h]
mov esi, dword ptr [edi]
mov eax, 0FFFFFFh
and esi, eax
push 1
push 2
mov dword ptr [ebp - 8], esi
and dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp - 8]
push 0
or eax, 025000000h
push edi
push eax
mov dword ptr [ebp - 0Ch], ebx
mov dword ptr [ebp - 010h], edi
mov dword ptr [ebp - 018h], esi
mov dword ptr [ebp - 034h], eax
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 020h], eax
je near ptr loc_7b2329
mov ecx, dword ptr [ebp - 8]
push 1
push 2
lea edx, [ebp - 038h]
push edx
or ecx, 024000000h
push eax
mov dword ptr [ebp - 030h], ecx
push ecx
mov ecx, ebx
call near ptr sub_7aeeca
mov edx, eax
test edx, edx
mov dword ptr [ebp - 01Ch], edx
je near ptr loc_7b2329
mov eax, dword ptr [edx + 010h]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 060h]
cmp ecx, dword ptr [eax]
jne near ptr loc_7b2329
and dword ptr [ebp - 02Ch], 0
and dword ptr [ebp - 024h], 0
mov ecx, esi
mov eax, esi
shl eax, 2
neg ecx
shl ecx, 2
mov dword ptr [ebp - 03Ch], ecx
mov dword ptr [ebp - 028h], eax
jmp short loc_7b2129
loc_7b2123:
mov edi, dword ptr [ebp - 010h]
mov edx, dword ptr [ebp - 01Ch]
loc_7b2129:
and dword ptr [ebp - 014h], 0
test esi, esi
jbe short loc_7b2195
mov ecx, dword ptr [edx + 8]
add ecx, eax
mov eax, dword ptr [edi + 8]
add eax, dword ptr [ebp - 024h]
loc_7b213c:
mov edx, dword ptr [ebx + 014h]
mov edi, dword ptr [eax]
mov edi, dword ptr [edx + edi*4]
mov dword ptr [ebp - 4], edi
mov edi, dword ptr [ecx]
mov edx, dword ptr [edx + edi*4]
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [edi]
cmp edi, dword ptr [edx]
jne short loc_7b2195
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [edi + 4]
cmp edi, dword ptr [edx + 4]
jne short loc_7b2195
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [edi + 8]
cmp edi, dword ptr [edx + 8]
jne short loc_7b2195
mov edi, dword ptr [ebp - 4]
mov edi, dword ptr [edi + 0Ch]
cmp edi, dword ptr [edx + 0Ch]
jne short loc_7b2195
mov edx, dword ptr [edx + 020h]
mov edi, dword ptr [ebp - 4]
xor edx, dword ptr [edi + 020h]
cmp edx, 080000h
jne short loc_7b2195
inc dword ptr [ebp - 014h]
add eax, 4
add ecx, 4
cmp dword ptr [ebp - 014h], esi
jb short loc_7b213c
loc_7b2195:
cmp dword ptr [ebp - 014h], esi
jne near ptr loc_7b230e
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7b21b5
mov ecx, eax
call near ptr sub_7851ab
mov ebx, eax
jmp short loc_7b21b7
loc_7b21b5:
xor ebx, ebx
loc_7b21b7:
test ebx, ebx
je near ptr loc_7b2331
push 0
push esi
lea eax, [esi + esi*2]
push eax
mov eax, dword ptr [ebp - 8]
or eax, 0F1000000h
push eax
mov ecx, ebx
call near ptr sub_785202
test eax, eax
jl near ptr loc_7b232c
mov edi, dword ptr [ebp - 01Ch]
push edi
mov ecx, ebx
call near ptr sub_7854e4
test eax, eax
jl near ptr loc_7b232c
shl esi, 2
mov ecx, esi
mov esi, dword ptr [edi + 010h]
mov edi, dword ptr [ebx + 010h]
mov eax, ecx
shr ecx, 2
rep movsd
mov edx, dword ptr [ebp - 020h]
mov ecx, eax
mov eax, dword ptr [ebp - 018h]
and ecx, 3
rep movsb
mov esi, dword ptr [edx + 8]
mov edi, dword ptr [ebx + 8]
shl eax, 2
add esi, eax
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 010h]
and ecx, 3
rep movsb
mov esi, dword ptr [edx + 8]
add esi, dword ptr [ebp - 028h]
mov edi, dword ptr [ebx + 8]
add edi, eax
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 018h]
and ecx, 3
rep movsb
mov esi, dword ptr [ebp - 01Ch]
mov esi, dword ptr [esi + 8]
mov edi, dword ptr [ebx + 8]
add esi, eax
mov ecx, eax
shr ecx, 2
shl edx, 3
add edi, edx
rep movsd
and dword ptr [ebp - 014h], 0
mov ecx, eax
mov eax, dword ptr [ebp - 0Ch]
and ecx, 3
rep movsb
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [ebx + 010h]
mov ecx, dword ptr [ecx]
mov esi, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ecx]
mov ecx, dword ptr [edx + ecx*1]
mov edi, dword ptr [eax + edi*4]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi]
cmp ecx, dword ptr [edi]
jne short loc_7b2298
mov edx, dword ptr [esi + 8]
cmp edx, dword ptr [edi + 8]
je short loc_7b22ae
loc_7b2298:
cmp ecx, dword ptr [eax]
jne short loc_7b22a4
mov edx, dword ptr [esi + 8]
cmp edx, dword ptr [eax + 8]
je short loc_7b22ae
loc_7b22a4:
mov esi, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [esi + 060h]
je short loc_7b22c1
jmp short loc_7b22b1
loc_7b22ae:
mov esi, dword ptr [ebp - 0Ch]
loc_7b22b1:
test byte ptr [esi + 093h], 1
jne short loc_7b22c1
mov dword ptr [ebp - 014h], 1
loc_7b22c1:
mov eax, dword ptr [esi]
push 0
push ebx
mov ecx, esi
call dword ptr [eax + 024h]
test eax, eax
jne short loc_7b22ff
cmp dword ptr [ebp - 014h], eax
jne short loc_7b22ff
mov ecx, dword ptr [ebp - 010h]
push dword ptr [ebp - 038h]
mov dword ptr [ecx], eax
mov ecx, dword ptr [ebp - 020h]
mov dword ptr [ecx], eax
mov eax, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [eax + 034h]
test eax, eax
je short loc_7b2338
mov eax, dword ptr [ebp - 030h]
mov ecx, dword ptr [ebp - 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebp - 034h]
mov ecx, dword ptr [ebp - 020h]
mov dword ptr [ecx], eax
jmp short loc_7b2308
loc_7b22ff:
push 1
mov ecx, ebx
call near ptr sub_784bd1
loc_7b2308:
mov ebx, dword ptr [ebp - 0Ch]
mov esi, dword ptr [ebp - 018h]
loc_7b230e:
mov ecx, dword ptr [ebp - 03Ch]
inc dword ptr [ebp - 02Ch]
add dword ptr [ebp - 028h], ecx
mov eax, esi
shl eax, 2
add dword ptr [ebp - 024h], eax
cmp dword ptr [ebp - 02Ch], 2
jb near ptr loc_7b2123
loc_7b2329:
xor eax, eax
inc eax
loc_7b232c:
pop edi
pop esi
pop ebx
leave
ret
loc_7b2331:
mov eax, 08007000Eh
jmp short loc_7b232c
loc_7b2338:
test byte ptr [esi + 093h], 1
je short loc_7b2386
test byte ptr [edi + 021h], 2
jne short loc_7b2386
mov eax, dword ptr [edi + 018h]
test al, 4
je short loc_7b2352
test al, 010h
jne short loc_7b2386
loc_7b2352:
push 1
mov ecx, ebx
call near ptr sub_784bd1
mov eax, dword ptr [ebp - 01Ch]
push offset aCannotMatchLer
push 0125Fh
push dword ptr [eax + 034h]
push esi
call near ptr sub_789a10
mov eax, dword ptr [ebp - 030h]
mov ecx, dword ptr [ebp - 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [ebp - 034h]
mov ecx, dword ptr [ebp - 020h]
add esp, 010h
mov dword ptr [ecx], eax
jmp short loc_7b2329
loc_7b2386:
mov edi, dword ptr [ebp - 038h]
mov eax, dword ptr [esi + 018h]
shl edi, 2
mov ecx, dword ptr [edi + eax*1]
test ecx, ecx
je short loc_7b239d
push 1
call near ptr sub_784bd1
loc_7b239d:
mov eax, dword ptr [esi + 018h]
mov dword ptr [edi + eax*1], ebx
xor eax, eax
jmp short loc_7b232c
.text ends
end
