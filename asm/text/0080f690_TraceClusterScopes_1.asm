.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public __TraceClusterScopes_1
public loc_80f6a9
public loc_80f6bf
public loc_80f6e4
public loc_80f6f4
public loc_80f728
public loc_80f738
public loc_80f746
public loc_80f75b
public loc_80f7a8
public loc_80f7b3
public loc_80f7ba
public loc_80f7bc
public loc_80f7cf
public loc_80f7e4
public loc_80f7e9
public loc_80f7f2
public loc_80f7fc
public loc_80f824
public loc_80f830
public loc_80f85e
public loc_80f866
public loc_80f874
public loc_80f8a8
public loc_80f8c3
public loc_80f8e3
public loc_80f8fb
public loc_80f910
public loc_80f93d
.text segment byte public use32 'CODE'
__TraceClusterScopes_1:
sub esp, 028h
mov eax, dword ptr [esp + 02Ch]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax + 4]
mov esi, dword ptr [eax + 8]
push edi
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 010h], esi
loc_80f6a9:
mov ecx, dword ptr [esi]
xor ebp, ebp
add ecx, 020h
mov dword ptr [esp + 014h], ecx
cmp dword ptr [ecx], 0
jbe near ptr loc_80f746
xor ebx, ebx
loc_80f6bf:
mov edx, dword ptr [ecx + 4]
lea eax, [ebx + edx*1]
mov edx, dword ptr [ebx + edx*1 + 4]
test edx, edx
je short loc_80f738
mov edi, dword ptr [eax]
mov eax, dword ptr [esi + 01Ch]
mov edx, dword ptr [eax + 8]
mov ecx, dword ptr [edx]
test ecx, ecx
je short loc_80f6f4
mov eax, dword ptr [edx + 0Ch]
xor esi, esi
test ecx, ecx
jbe short loc_80f6f4
loc_80f6e4:
cmp dword ptr [eax], edi
je near ptr loc_80f7b3
add eax, 024h
inc esi
cmp esi, ecx
jb short loc_80f6e4
loc_80f6f4:
mov esi, dword ptr [edx + 0Ch]
lea eax, [ecx + ecx*8]
inc ecx
lea eax, [esi + eax*4]
mov dword ptr [edx], ecx
xor ecx, ecx
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax], edi
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], 1
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], 0FFFFFFFFh
mov dword ptr [eax + 020h], edx
loc_80f728:
cmp eax, ecx
je near ptr loc_80f93d
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
loc_80f738:
mov eax, dword ptr [ecx]
inc ebp
add ebx, 0Ch
cmp ebp, eax
jb near ptr loc_80f6bf
loc_80f746:
mov eax, dword ptr [esi + 4]
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 01Ch], ebx
jbe near ptr loc_80f8c3
mov dword ptr [esp + 020h], ebx
loc_80f75b:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + ebx*4]
cmp eax, -1
je near ptr loc_80f8a8
lea edx, [eax + eax*4]
mov eax, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 020h]
mov eax, dword ptr [eax + 8]
lea edx, [eax + edx*8]
mov eax, dword ptr [esi]
mov dword ptr [esp + 030h], edx
mov eax, dword ptr [eax + 030h]
mov edx, dword ptr [edx + 01Ch]
add eax, edi
xor edi, edi
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [edx + 8]
mov dword ptr [esp + 028h], edi
mov edx, dword ptr [eax]
test edx, edx
jbe near ptr loc_80f8a8
cmp edi, edx
mov dword ptr [esp + 018h], edi
jae short loc_80f7ba
loc_80f7a8:
mov edi, dword ptr [eax + 0Ch]
mov eax, dword ptr [esp + 018h]
add edi, eax
jmp short loc_80f7bc
loc_80f7b3:
xor ecx, ecx
jmp near ptr loc_80f728
loc_80f7ba:
xor edi, edi
loc_80f7bc:
mov esi, dword ptr [ecx]
xor ebp, ebp
xor edx, edx
cmp esi, ebp
jbe short loc_80f7e9
mov eax, dword ptr [esp + 014h]
mov ebx, dword ptr [edi]
mov eax, dword ptr [eax + 4]
loc_80f7cf:
cmp dword ptr [eax], ebx
je short loc_80f7e4
inc edx
add eax, 0Ch
cmp edx, esi
jb short loc_80f7cf
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 8]
jmp short loc_80f7fc
loc_80f7e4:
cmp edx, -1
jne short loc_80f7f2
loc_80f7e9:
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [ecx + 8]
jmp short loc_80f7fc
loc_80f7f2:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [ecx + edx*4]
loc_80f7fc:
cmp edx, 2
je short loc_80f874
mov ecx, dword ptr [esp + 010h]
cmp edx, ebp
mov edx, dword ptr [ecx + 01Ch]
je near ptr loc_80f8e3
mov esi, dword ptr [edx + 8]
mov ebx, dword ptr [edi]
mov edx, dword ptr [esi]
cmp edx, ebp
je short loc_80f830
mov eax, dword ptr [esi + 0Ch]
xor edi, edi
cmp edx, ebp
jbe short loc_80f830
loc_80f824:
cmp dword ptr [eax], ebx
je short loc_80f85e
add eax, 024h
inc edi
cmp edi, edx
jb short loc_80f824
loc_80f830:
mov edi, dword ptr [esi + 0Ch]
lea eax, [edx + edx*8]
inc edx
lea eax, [edi + eax*4]
mov dword ptr [esi], edx
mov dword ptr [eax], ebx
mov dword ptr [eax + 4], ebp
mov dword ptr [eax + 8], 1
mov dword ptr [eax + 010h], ebp
mov dword ptr [eax + 014h], esi
mov dword ptr [eax + 0Ch], ebp
mov dword ptr [eax + 018h], ebp
mov dword ptr [eax + 01Ch], 0FFFFFFFFh
mov dword ptr [eax + 020h], ecx
loc_80f85e:
cmp eax, ebp
je near ptr loc_80f910
loc_80f866:
mov ecx, dword ptr [esp + 01Ch]
mov edx, 1
shl edx, cl
or dword ptr [eax + 018h], edx
loc_80f874:
mov eax, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 018h]
mov edi, dword ptr [esp + 028h]
add edx, 024h
mov ecx, dword ptr [eax + 01Ch]
mov dword ptr [esp + 018h], edx
inc edi
mov eax, dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 028h], edi
mov edx, dword ptr [eax]
cmp edi, edx
jb near ptr loc_80f7a8
mov esi, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 01Ch]
loc_80f8a8:
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esi + 4]
inc ebx
add edx, 0Ch
cmp ebx, eax
mov dword ptr [esp + 01Ch], ebx
mov dword ptr [esp + 020h], edx
jb near ptr loc_80f75b
loc_80f8c3:
mov eax, dword ptr [esp + 02Ch]
add esi, 028h
dec eax
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 02Ch], eax
jne near ptr loc_80f6a9
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 028h
ret
loc_80f8e3:
mov eax, dword ptr [edx + 8]
mov esi, dword ptr [eax]
cmp esi, ebp
je short loc_80f874
mov eax, dword ptr [eax + 0Ch]
xor edx, edx
cmp esi, ebp
jbe near ptr loc_80f874
mov edi, dword ptr [edi]
loc_80f8fb:
cmp dword ptr [eax], edi
je near ptr loc_80f866
add eax, 024h
inc edx
cmp edx, esi
jb short loc_80f8fb
jmp near ptr loc_80f874
loc_80f910:
push 020h
mov dword ptr [esp + 034h], 1
call near ptr _Z8_rwerroriz
lea edx, [esp + 034h]
mov dword ptr [esp + 038h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
loc_80f93d:
push 020h
mov dword ptr [esp + 034h], 1
call near ptr _Z8_rwerroriz
mov dword ptr [esp + 038h], eax
lea eax, [esp + 034h]
push eax
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
mov eax, 020h
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
