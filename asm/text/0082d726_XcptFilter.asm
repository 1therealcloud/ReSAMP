.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern __imp__UnhandledExceptionFilter@4:byte
extern unk_8e3588:byte
extern unk_8e358c:byte
extern unk_8e3594:byte
public __XcptFilter
public loc_82d741
public loc_82d752
public loc_82d760
public loc_82d762
public loc_82d789
public loc_82d7c1
public loc_82d7e2
public loc_82d7f8
public loc_82d809
public loc_82d81a
public loc_82d82b
public loc_82d83c
public loc_82d84d
public loc_82d85c
public loc_82d869
public loc_82d870
public loc_82d877
public loc_82d87c
public loc_82d885
.text segment byte public use32 'CODE'
__XcptFilter:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
push edi
call near ptr __getptd
mov edi, dword ptr [ebp + 8]
mov esi, eax
mov edx, dword ptr [esi + 054h]
mov eax, dword ptr ds:[unk_8e3594]
mov ecx, edx
loc_82d741:
cmp dword ptr [ecx], edi
je short loc_82d752
lea ebx, [eax + eax*2]
add ecx, 0Ch
lea ebx, [edx + ebx*4]
cmp ecx, ebx
jb short loc_82d741
loc_82d752:
lea eax, [eax + eax*2]
lea eax, [edx + eax*4]
cmp ecx, eax
jae short loc_82d760
cmp dword ptr [ecx], edi
je short loc_82d762
loc_82d760:
xor ecx, ecx
loc_82d762:
test ecx, ecx
je near ptr loc_82d87c
mov ebx, dword ptr [ecx + 8]
test ebx, ebx
mov dword ptr [ebp + 8], ebx
je near ptr loc_82d87c
cmp ebx, 5
jne short loc_82d789
and dword ptr [ecx + 8], 0
xor eax, eax
inc eax
jmp near ptr loc_82d885
loc_82d789:
cmp ebx, 1
je near ptr loc_82d877
mov eax, dword ptr [esi + 058h]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [esi + 058h], eax
mov eax, dword ptr [ecx + 4]
cmp eax, 8
jne near ptr loc_82d869
mov edx, dword ptr ds:[unk_8e3588]
mov eax, dword ptr ds:[unk_8e358c]
add eax, edx
cmp edx, eax
jge short loc_82d7e2
lea eax, [edx + edx*2]
shl eax, 2
loc_82d7c1:
mov edi, dword ptr [esi + 054h]
and dword ptr [eax + edi*1 + 8], 0
mov edi, dword ptr ds:[unk_8e3588]
mov ebx, dword ptr ds:[unk_8e358c]
inc edx
add ebx, edi
add eax, 0Ch
cmp edx, ebx
jl short loc_82d7c1
mov ebx, dword ptr [ebp + 8]
loc_82d7e2:
mov ecx, dword ptr [ecx]
cmp ecx, 0C000008Eh
mov edi, dword ptr [esi + 05Ch]
jne short loc_82d7f8
mov dword ptr [esi + 05Ch], 083h
jmp short loc_82d85c
loc_82d7f8:
cmp ecx, 0C0000090h
jne short loc_82d809
mov dword ptr [esi + 05Ch], 081h
jmp short loc_82d85c
loc_82d809:
cmp ecx, 0C0000091h
jne short loc_82d81a
mov dword ptr [esi + 05Ch], 084h
jmp short loc_82d85c
loc_82d81a:
cmp ecx, 0C0000093h
jne short loc_82d82b
mov dword ptr [esi + 05Ch], 085h
jmp short loc_82d85c
loc_82d82b:
cmp ecx, 0C000008Dh
jne short loc_82d83c
mov dword ptr [esi + 05Ch], 082h
jmp short loc_82d85c
loc_82d83c:
cmp ecx, 0C000008Fh
jne short loc_82d84d
mov dword ptr [esi + 05Ch], 086h
jmp short loc_82d85c
loc_82d84d:
cmp ecx, 0C0000092h
jne short loc_82d85c
mov dword ptr [esi + 05Ch], 08Ah
loc_82d85c:
push dword ptr [esi + 05Ch]
push 8
call ebx
pop ecx
mov dword ptr [esi + 05Ch], edi
jmp short loc_82d870
loc_82d869:
and dword ptr [ecx + 8], 0
push eax
call ebx
loc_82d870:
mov eax, dword ptr [ebp - 4]
pop ecx
mov dword ptr [esi + 058h], eax
loc_82d877:
or eax, 0FFFFFFFFh
jmp short loc_82d885
loc_82d87c:
push dword ptr [ebp + 0Ch]
call dword ptr ds:[__imp__UnhandledExceptionFilter@4]
loc_82d885:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
