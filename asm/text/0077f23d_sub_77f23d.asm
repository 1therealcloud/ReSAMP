.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f21d:near
public sub_77f23d
public loc_77f256
public loc_77f2cd
public loc_77f2d9
public loc_77f2f7
public loc_77f2fb
public loc_77f300
public loc_77f304
public loc_77f31b
public loc_77f323
public loc_77f326
public loc_77f335
public loc_77f341
public loc_77f350
public loc_77f35d
public loc_77f364
public loc_77f379
public loc_77f37b
.text segment byte public use32 'CODE'
sub_77f23d:
push ebp
mov ebp, esp
push ecx
mov edx, dword ptr [ebp + 8]
test edx, edx
push esi
push edi
mov esi, ecx
jne short loc_77f256
mov eax, 08876086Ch
jmp near ptr loc_77f37b
loc_77f256:
cmp edx, 0FFFFh
ja near ptr loc_77f326
lea eax, [ebp + 8]
push eax
mov ecx, esi
call near ptr sub_77f21d
test eax, eax
jl near ptr loc_77f37b
mov edi, dword ptr [ebp + 8]
lea eax, [edx - 1]
cmp eax, dword ptr [edi + 0Ch]
jae near ptr loc_77f35d
mov edx, dword ptr [edi + 010h]
lea ecx, [eax + eax*4]
lea ecx, [edx + ecx*4]
mov edx, dword ptr [esi + 0Ch]
add ecx, edx
mov edx, dword ptr [ebp + 0Ch]
mov dword ptr [edx], ecx
mov ecx, dword ptr [ecx + 0Ch]
add ecx, dword ptr [esi + 0Ch]
cmp dword ptr [ebp + 014h], 0
push ebx
mov ebx, dword ptr [ebp + 010h]
mov dword ptr [ebx], ecx
je short loc_77f323
mov ecx, dword ptr [edx]
mov ebx, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx]
mov edi, dword ptr [edi + 0Ch]
add edx, ebx
inc eax
cmp eax, edi
mov dword ptr [ebp + 0Ch], 1
mov dword ptr [ebp - 4], edi
jae short loc_77f31b
add ecx, 014h
mov dword ptr [ebp + 010h], eax
mov dword ptr [ebp + 8], ecx
loc_77f2cd:
mov eax, dword ptr [ecx]
add eax, ebx
cmp edx, eax
je short loc_77f304
mov edi, eax
mov esi, edx
loc_77f2d9:
mov cl, byte ptr [esi]
mov al, cl
cmp cl, byte ptr [edi]
jne short loc_77f2fb
test al, al
je short loc_77f2f7
mov cl, byte ptr [esi + 1]
mov al, cl
cmp cl, byte ptr [edi + 1]
jne short loc_77f2fb
inc esi
inc esi
inc edi
inc edi
test al, al
jne short loc_77f2d9
loc_77f2f7:
xor eax, eax
jmp short loc_77f300
loc_77f2fb:
sbb eax, eax
sbb eax, -1
loc_77f300:
test eax, eax
jne short loc_77f31b
loc_77f304:
mov ecx, dword ptr [ebp + 8]
inc dword ptr [ebp + 0Ch]
add ecx, 014h
inc dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 010h]
cmp eax, dword ptr [ebp - 4]
mov dword ptr [ebp + 8], ecx
jb short loc_77f2cd
loc_77f31b:
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax], ecx
loc_77f323:
pop ebx
jmp short loc_77f379
loc_77f326:
test edx, edx
jge short loc_77f350
mov eax, dword ptr [ebp + 0Ch]
neg edx
test eax, eax
je short loc_77f335
mov dword ptr [eax], edx
loc_77f335:
mov eax, dword ptr [ebp + 010h]
test eax, eax
je short loc_77f341
add edx, 014h
mov dword ptr [eax], edx
loc_77f341:
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_77f379
mov dword ptr [eax], 1
jmp short loc_77f379
loc_77f350:
mov eax, dword ptr [esi]
push edx
push 0
push esi
call dword ptr [eax + 020h]
test eax, eax
jne short loc_77f364
loc_77f35d:
mov eax, 088760B59h
jmp short loc_77f37b
loc_77f364:
push dword ptr [ebp + 014h]
mov ecx, esi
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push eax
call near ptr sub_77f23d
test eax, eax
jl short loc_77f37b
loc_77f379:
xor eax, eax
loc_77f37b:
pop edi
pop esi
leave
ret 010h
.text ends
end
