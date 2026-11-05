.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_78506d:near
extern sub_79df56:near
extern sub_79dfaf:near
extern sub_7af2f0:near
public sub_79e3be
public loc_79e452
public loc_79e463
public loc_79e469
public loc_79e481
public loc_79e4b1
public loc_79e4e3
public loc_79e4f0
public loc_79e507
public loc_79e520
public loc_79e53c
public loc_79e55e
public loc_79e596
public loc_79e5b6
public loc_79e5bd
public loc_79e5c5
public loc_79e5d7
public loc_79e5e9
public loc_79e5f3
public loc_79e606
public loc_79e633
public loc_79e635
public loc_79e67a
public loc_79e6a4
public loc_79e6a8
public loc_79e6af
public loc_79e6b7
public loc_79e6c5
public loc_79e6db
public loc_79e712
public loc_79e721
public loc_79e728
public loc_79e735
public loc_79e75a
public loc_79e7a5
public loc_79e7b5
public loc_79e7bf
public loc_79e7c8
public loc_79e7d6
public loc_79e83d
public loc_79e85b
public loc_79e867
public loc_79e87b
public loc_79e887
public loc_79e893
public loc_79e89d
public loc_79e8b0
public loc_79e8ca
public loc_79e8cd
public loc_79e8e6
public loc_79e8ed
public loc_79e92e
public loc_79e93b
public loc_79e93f
public loc_79e94b
public loc_79e960
public loc_79e962
.text segment byte public use32 'CODE'
sub_79e3be:
push ebp
lea ebp, [esp - 078h]
sub esp, 0ACh
push ebx
mov ebx, ecx
push esi
mov esi, dword ptr [ebx + 098h]
mov ecx, dword ptr [esi]
push edi
mov edi, ecx
and edi, 0FFFFFFh
test esi, esi
mov dword ptr [ebp + 05Ch], ebx
mov dword ptr [ebp + 060h], edi
je near ptr loc_79e960
test ecx, ecx
je near ptr loc_79e960
mov eax, dword ptr [esi + 4]
xor edx, edx
div edi
and dword ptr [ebp + 064h], 0
and ecx, 0FF000000h
cmp ecx, 030000000h
mov dword ptr [ebp + 070h], eax
je near ptr loc_79e94b
cmp dword ptr [esi + 0Ch], edi
jne near ptr loc_79e94b
mov eax, dword ptr [ebx + 030h]
and dword ptr [ebp + 050h], 0
xor edi, edi
and eax, 0FFFFh
inc edi
cmp eax, 0104h
je short loc_79e469
push esi
mov ecx, ebx
call near ptr sub_79dfaf
test eax, eax
je short loc_79e469
mov eax, dword ptr [ebx + 098h]
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
jbe short loc_79e469
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + 010h]
loc_79e452:
mov esi, dword ptr [eax]
mov esi, dword ptr [edx + esi*4]
cmp dword ptr [esi + 0Ch], 3
jne short loc_79e463
mov dword ptr [ebp + 064h], edi
mov dword ptr [ebp + 050h], edi
loc_79e463:
add eax, 4
dec ecx
jne short loc_79e452
loc_79e469:
and dword ptr [ebp + 068h], 0
cmp dword ptr [ebp + 070h], 0
jbe near ptr loc_79e53c
and dword ptr [ebp + 054h], 0
lea eax, [ebp - 034h]
mov dword ptr [ebp + 074h], eax
loc_79e481:
mov edi, dword ptr [ebp + 074h]
or eax, 0FFFFFFFFh
stosd
and dword ptr [ebp + 06Ch], 0
stosd
stosd
stosd
or eax, 0FFFFFFFFh
cmp dword ptr [ebp + 060h], 0
lea edi, [ebp]
stosd
stosd
stosd
stosd
jbe short loc_79e507
mov eax, dword ptr [ebp + 054h]
mov ecx, dword ptr [ebx + 098h]
mov edx, dword ptr [ebx + 014h]
mov edi, dword ptr [ebx + 010h]
mov dword ptr [ebp + 058h], eax
loc_79e4b1:
mov esi, dword ptr [ebp + 058h]
mov eax, dword ptr [ecx + 8]
mov eax, dword ptr [esi + eax*1]
mov esi, dword ptr [edx + eax*4]
mov ebx, dword ptr [ebp + 06Ch]
mov eax, dword ptr [ecx + 010h]
mov eax, dword ptr [eax + ebx*4]
mov ebx, dword ptr [esi]
mov ebx, dword ptr [edi + ebx*4]
test byte ptr [ebx + 4], 080h
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 0Ch]
je short loc_79e4e3
mov esi, dword ptr [ebp + 068h]
lea esi, [eax + esi*4]
mov dword ptr [ebp + esi*4 - 034h], eax
jmp short loc_79e4f0
loc_79e4e3:
mov ebx, dword ptr [ebp + 068h]
mov esi, dword ptr [esi + 0Ch]
lea ebx, [eax + ebx*4]
mov dword ptr [ebp + ebx*4 - 034h], esi
loc_79e4f0:
and dword ptr [ebp + eax*4], 0
inc dword ptr [ebp + 06Ch]
mov eax, dword ptr [ebp + 06Ch]
add dword ptr [ebp + 058h], 4
cmp eax, dword ptr [ebp + 060h]
jb short loc_79e4b1
mov ebx, dword ptr [ebp + 05Ch]
loc_79e507:
push 5
lea eax, [ebp]
push eax
push dword ptr [ebp + 074h]
call near ptr sub_79df56
test eax, eax
jne short loc_79e520
mov dword ptr [ebp + 064h], 1
loc_79e520:
mov eax, dword ptr [ebp + 060h]
inc dword ptr [ebp + 068h]
add dword ptr [ebp + 074h], 010h
shl eax, 2
add dword ptr [ebp + 054h], eax
mov eax, dword ptr [ebp + 068h]
cmp eax, dword ptr [ebp + 070h]
jb near ptr loc_79e481
loc_79e53c:
xor esi, esi
cmp dword ptr [ebp + 064h], esi
je near ptr loc_79e92e
cmp dword ptr [ebp + 060h], 4
mov dword ptr [ebp + 068h], esi
mov dword ptr [ebp + 05Ch], esi
jne near ptr loc_79e7a5
mov dword ptr [ebp + 074h], 1
loc_79e55e:
xor ecx, ecx
cmp dword ptr [ebp + 074h], ecx
je near ptr loc_79e5e9
xor eax, eax
lea edi, [ebp]
stosd
stosd
stosd
stosd
or eax, 0FFFFFFFFh
lea edi, [ebp + 010h]
stosd
stosd
stosd
stosd
or dword ptr [ebp + esi*4], 0FFFFFFFFh
cmp dword ptr [ebp + 070h], ecx
mov dword ptr [ebp + esi*4 + 010h], ecx
mov dword ptr [ebp + 074h], ecx
jbe short loc_79e5c5
mov eax, dword ptr [ebp + 070h]
lea edi, [ebp - 034h]
mov dword ptr [ebp + 064h], eax
loc_79e596:
push 5
lea eax, [ebp]
push eax
push edi
call near ptr sub_79df56
test eax, eax
je short loc_79e5b6
push 5
lea eax, [ebp]
push eax
push edi
call near ptr sub_79df56
test eax, eax
jne short loc_79e5bd
loc_79e5b6:
mov dword ptr [ebp + 074h], 1
loc_79e5bd:
add edi, 010h
dec dword ptr [ebp + 064h]
jne short loc_79e596
loc_79e5c5:
cmp dword ptr [ebp + 050h], 0
je short loc_79e5d7
cmp esi, 3
je short loc_79e5d7
mov dword ptr [ebp + 074h], 1
loc_79e5d7:
cmp dword ptr [ebp + 074h], 0
je short loc_79e606
inc esi
cmp esi, 4
jb near ptr loc_79e55e
xor ecx, ecx
loc_79e5e9:
mov dword ptr [ebp + 074h], 1
mov dword ptr [ebp + 06Ch], ecx
loc_79e5f3:
cmp dword ptr [ebp + 074h], 0
je near ptr loc_79e735
xor edx, edx
xor esi, esi
mov dword ptr [ebp + 064h], esi
jmp short loc_79e635
loc_79e606:
push 4
push dword ptr [ebp + 070h]
lea eax, [ebp]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
test eax, eax
jl near ptr loc_79e962
push 4
push dword ptr [ebp + 070h]
lea eax, [ebp + 010h]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
jmp near ptr loc_79e93b
loc_79e633:
xor edx, edx
loc_79e635:
mov ecx, dword ptr [ebp + 06Ch]
cmp esi, ecx
je near ptr loc_79e712
xor eax, eax
lea edi, [ebp]
stosd
stosd
stosd
stosd
or eax, 0FFFFFFFFh
lea edi, [ebp + 010h]
stosd
stosd
stosd
stosd
lea eax, [ebp]
or dword ptr [eax + ecx*4], 0FFFFFFFFh
or dword ptr [eax + esi*4], 0FFFFFFFFh
cmp dword ptr [ebp + 070h], edx
mov dword ptr [ebp + ecx*4 + 010h], edx
mov dword ptr [ebp + esi*4 + 010h], edx
mov dword ptr [ebp + 074h], edx
mov dword ptr [ebp + 058h], edx
jbe short loc_79e6b7
mov eax, dword ptr [ebp + 070h]
lea edi, [ebp - 034h]
mov dword ptr [ebp + 054h], eax
loc_79e67a:
push 5
lea eax, [ebp]
push eax
push edi
call near ptr sub_79df56
mov dword ptr [ebp - 4], eax
push 5
lea eax, [ebp + 010h]
push eax
push edi
call near ptr sub_79df56
cmp dword ptr [ebp - 4], 0
jne short loc_79e6a4
mov dword ptr [ebp + 058h], 1
jmp short loc_79e6a8
loc_79e6a4:
test eax, eax
jne short loc_79e6af
loc_79e6a8:
mov dword ptr [ebp + 074h], 1
loc_79e6af:
add edi, 010h
dec dword ptr [ebp + 054h]
jne short loc_79e67a
loc_79e6b7:
xor eax, eax
cmp dword ptr [ebp + 050h], eax
je short loc_79e6c5
mov dword ptr [ebp + 074h], 1
loc_79e6c5:
cmp dword ptr [ebp + 074h], eax
je short loc_79e721
cmp dword ptr [ebp + 058h], eax
jne short loc_79e712
cmp dword ptr [ebp + 050h], 0
je short loc_79e6db
cmp dword ptr [ebp + 0Ch], 0
je short loc_79e712
loc_79e6db:
lea esi, [ebp]
lea edi, [ebp + 020h]
movsd
movsd
movsd
movsd
or eax, 0FFFFFFFFh
lea edi, [ebp + 030h]
stosd
stosd
stosd
stosd
or eax, 0FFFFFFFFh
lea edi, [ebp + 040h]
stosd
stosd
stosd
stosd
mov eax, dword ptr [ebp + 06Ch]
and dword ptr [ebp + eax*4 + 030h], 0
mov eax, dword ptr [ebp + 064h]
and dword ptr [ebp + eax*4 + 040h], 0
mov dword ptr [ebp + 05Ch], 1
mov esi, eax
loc_79e712:
inc esi
cmp esi, 4
mov dword ptr [ebp + 064h], esi
jb near ptr loc_79e633
jmp short loc_79e728
loc_79e721:
mov dword ptr [ebp + 068h], 1
loc_79e728:
inc dword ptr [ebp + 06Ch]
cmp dword ptr [ebp + 06Ch], 4
jb near ptr loc_79e5f3
loc_79e735:
cmp dword ptr [ebp + 068h], 0
je short loc_79e75a
push 4
push dword ptr [ebp + 070h]
lea eax, [ebp]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
test eax, eax
jl near ptr loc_79e962
push 4
jmp near ptr loc_79e8ca
loc_79e75a:
cmp dword ptr [ebp + 05Ch], 0
je near ptr loc_79e8e6
push 4
push dword ptr [ebp + 070h]
lea eax, [ebp + 020h]
push eax
mov ecx, ebx
mov dword ptr [ebp + 068h], 1
call near ptr sub_7af2f0
test eax, eax
jl near ptr loc_79e962
push 4
push dword ptr [ebp + 070h]
lea eax, [ebp + 030h]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
test eax, eax
jl near ptr loc_79e962
push 4
lea eax, [ebp + 040h]
jmp near ptr loc_79e8cd
loc_79e7a5:
cmp dword ptr [ebp + 060h], 3
jne near ptr loc_79e8e6
or dword ptr [ebp + 05Ch], 0FFFFFFFFh
xor eax, eax
loc_79e7b5:
cmp dword ptr [ebp + eax*4 - 034h], -1
jne short loc_79e7bf
mov dword ptr [ebp + 05Ch], eax
loc_79e7bf:
inc eax
cmp eax, 4
jb short loc_79e7b5
mov dword ptr [ebp + 06Ch], esi
loc_79e7c8:
cmp dword ptr [ebp + 068h], 0
jne near ptr loc_79e8b0
xor ecx, ecx
xor esi, esi
loc_79e7d6:
cmp dword ptr [ebp + 068h], ecx
jne near ptr loc_79e89d
cmp esi, dword ptr [ebp + 06Ch]
je near ptr loc_79e893
mov edx, dword ptr [ebp + 05Ch]
cmp esi, edx
je near ptr loc_79e893
cmp dword ptr [ebp + 06Ch], edx
je near ptr loc_79e893
or eax, 0FFFFFFFFh
lea edi, [ebp]
stosd
stosd
stosd
stosd
xor eax, eax
lea edi, [ebp + 010h]
stosd
stosd
stosd
stosd
mov edi, dword ptr [ebp + 06Ch]
shl edi, 2
lea eax, [ebp]
mov dword ptr [edi + eax*1], ecx
mov dword ptr [eax + esi*4], ecx
or dword ptr [ebp + edi*1 + 010h], 0FFFFFFFFh
or dword ptr [ebp + esi*4 + 010h], 0FFFFFFFFh
or dword ptr [ebp + edx*4 + 010h], 0FFFFFFFFh
xor edi, edi
cmp dword ptr [ebp + 070h], ecx
mov dword ptr [ebp + 074h], ecx
jbe short loc_79e867
lea eax, [ebp - 034h]
mov dword ptr [ebp + 064h], eax
loc_79e83d:
cmp dword ptr [ebp + 074h], ecx
jne short loc_79e867
push 5
lea eax, [ebp]
push eax
push dword ptr [ebp + 064h]
call near ptr sub_79df56
test eax, eax
jne short loc_79e85b
mov dword ptr [ebp + 074h], 1
loc_79e85b:
add dword ptr [ebp + 064h], 010h
inc edi
xor ecx, ecx
cmp edi, dword ptr [ebp + 070h]
jb short loc_79e83d
loc_79e867:
cmp dword ptr [ebp + 0Ch], ecx
jne short loc_79e887
cmp dword ptr [ebp], ecx
je short loc_79e87b
cmp dword ptr [ebp + 4], ecx
je short loc_79e87b
cmp dword ptr [ebp + 8], ecx
jne short loc_79e887
loc_79e87b:
cmp dword ptr [ebp + 050h], ecx
je short loc_79e887
mov dword ptr [ebp + 074h], 1
loc_79e887:
cmp dword ptr [ebp + 074h], ecx
jne short loc_79e893
mov dword ptr [ebp + 068h], 1
loc_79e893:
inc esi
cmp esi, 4
jb near ptr loc_79e7d6
loc_79e89d:
inc dword ptr [ebp + 06Ch]
cmp dword ptr [ebp + 06Ch], 4
jb near ptr loc_79e7c8
cmp dword ptr [ebp + 068h], 0
je short loc_79e8e6
loc_79e8b0:
push 3
push dword ptr [ebp + 070h]
lea eax, [ebp]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
test eax, eax
jl near ptr loc_79e962
push 3
loc_79e8ca:
lea eax, [ebp + 010h]
loc_79e8cd:
push dword ptr [ebp + 070h]
mov ecx, ebx
push eax
call near ptr sub_7af2f0
test eax, eax
jl near ptr loc_79e962
cmp dword ptr [ebp + 068h], 0
jne short loc_79e93f
loc_79e8e6:
xor esi, esi
cmp dword ptr [ebp + 060h], esi
jbe short loc_79e93f
loc_79e8ed:
mov ecx, dword ptr [ebx + 014h]
push dword ptr [ebp + 060h]
or eax, 0FFFFFFFFh
push dword ptr [ebp + 070h]
lea edi, [ebp]
stosd
stosd
stosd
stosd
mov eax, dword ptr [ebx + 098h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax + esi*4]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 0Ch]
and dword ptr [ebp + eax*4], 0
lea eax, [ebp]
push eax
mov ecx, ebx
call near ptr sub_7af2f0
test eax, eax
jl short loc_79e962
inc esi
cmp esi, dword ptr [ebp + 060h]
jb short loc_79e8ed
jmp short loc_79e93f
loc_79e92e:
push dword ptr [ebx + 098h]
mov ecx, ebx
call near ptr sub_78506d
loc_79e93b:
test eax, eax
jl short loc_79e962
loc_79e93f:
mov ecx, dword ptr [ebx + 098h]
xor eax, eax
mov dword ptr [ecx], eax
jmp short loc_79e962
loc_79e94b:
push esi
mov ecx, ebx
call near ptr sub_78506d
test eax, eax
jl short loc_79e962
mov eax, dword ptr [ebx + 098h]
and dword ptr [eax], 0
loc_79e960:
xor eax, eax
loc_79e962:
pop edi
pop esi
pop ebx
add ebp, 078h
leave
ret
.text ends
end
