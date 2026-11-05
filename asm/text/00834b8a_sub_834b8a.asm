.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String1:byte
extern __SEH_epilog:near
extern __chkstk:near
extern __imp__CompareStringA@24:byte
extern __imp__CompareStringW@24:byte
extern __imp__GetCPInfo@8:byte
extern __imp__GetLastError@0:byte
extern __imp__MultiByteToWideChar@24:byte
extern __try:near
extern _free:near
extern _malloc:near
extern _strncnt_0:near
extern sub_82aad4:near
extern sub_8338f9:near
extern sub_8344ca:near
extern sub_834513:near
extern unk_88ddd8:byte
extern unk_8e31bc:byte
extern unk_c9af30:byte
extern unk_c9af40:byte
extern unk_c9af9c:byte
public sub_834b8a
public loc_834bcb
public loc_834be0
public loc_834bf4
public loc_834c08
public loc_834c40
public loc_834c4d
public loc_834c52
public loc_834c59
public loc_834c66
public loc_834c6e
public loc_834c96
public loc_834caa
public loc_834cb3
public loc_834cce
public loc_834cea
public loc_834cf6
public loc_834d51
public loc_834d70
public loc_834de7
public loc_834e02
public loc_834e2e
public loc_834e3b
public loc_834e4a
public loc_834e52
public loc_834e62
public loc_834e6f
public loc_834e7f
public loc_834e83
public loc_834ec7
public loc_834ed0
public loc_834efe
public loc_834f00
.text segment byte public use32 'CODE'
sub_834b8a:
push 040h
push offset unk_88ddd8
call near ptr __try
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov dword ptr [ebp - 01Ch], eax
xor edi, edi
xor esi, esi
inc esi
cmp dword ptr ds:[unk_c9af9c], edi
jne short loc_834be0
push esi
mov eax, offset String1
push eax
push esi
push eax
push edi
push edi
call dword ptr ds:[__imp__CompareStringW@24]
test eax, eax
je short loc_834bcb
mov dword ptr ds:[unk_c9af9c], esi
jmp short loc_834be0
loc_834bcb:
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 078h
jne short loc_834be0
mov dword ptr ds:[unk_c9af9c], 2
loc_834be0:
cmp dword ptr [ebp + 014h], edi
jle short loc_834bf4
push dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 010h]
call near ptr _strncnt_0
pop ecx
mov dword ptr [ebp + 014h], eax
loc_834bf4:
mov eax, dword ptr [ebp + 01Ch]
cmp eax, edi
jle short loc_834c08
push eax
mov eax, dword ptr [ebp + 018h]
call near ptr _strncnt_0
pop ecx
mov dword ptr [ebp + 01Ch], eax
loc_834c08:
mov ecx, dword ptr ds:[unk_c9af9c]
push 2
pop ebx
cmp ecx, ebx
je near ptr loc_834e52
cmp ecx, edi
je near ptr loc_834e52
cmp ecx, esi
jne near ptr loc_834e7f
mov dword ptr [ebp - 020h], edi
mov dword ptr [ebp - 024h], edi
mov dword ptr [ebp - 028h], edi
cmp dword ptr [ebp + 020h], edi
jne short loc_834c40
mov ecx, dword ptr ds:[unk_c9af40]
mov dword ptr [ebp + 020h], ecx
loc_834c40:
cmp dword ptr [ebp + 014h], edi
je short loc_834c4d
cmp eax, edi
jne near ptr loc_834cf6
loc_834c4d:
cmp dword ptr [ebp + 014h], eax
jne short loc_834c59
loc_834c52:
mov eax, ebx
jmp near ptr loc_834f00
loc_834c59:
cmp eax, esi
jg near ptr loc_834efe
cmp dword ptr [ebp + 014h], esi
jle short loc_834c6e
loc_834c66:
push 3
pop eax
jmp near ptr loc_834f00
loc_834c6e:
lea eax, [ebp - 03Ch]
push eax
push dword ptr [ebp + 020h]
call dword ptr ds:[__imp__GetCPInfo@8]
test eax, eax
je near ptr loc_834e7f
cmp dword ptr [ebp + 014h], edi
jle short loc_834cb3
cmp dword ptr [ebp - 03Ch], ebx
jb short loc_834c66
lea eax, [ebp - 036h]
cmp byte ptr [ebp - 036h], 0
je short loc_834c66
loc_834c96:
mov dl, byte ptr [eax + 1]
test dl, dl
je short loc_834c66
mov ecx, dword ptr [ebp + 010h]
mov cl, byte ptr [ecx]
cmp cl, byte ptr [eax]
jb short loc_834caa
db 03Ah,0CAh ; cmp cl, dl
jbe short loc_834c52
loc_834caa:
add eax, ebx
cmp byte ptr [eax], 0
jne short loc_834c96
jmp short loc_834c66
loc_834cb3:
cmp dword ptr [ebp + 01Ch], edi
jle short loc_834cf6
cmp dword ptr [ebp - 03Ch], ebx
jb near ptr loc_834efe
lea eax, [ebp - 036h]
cmp byte ptr [ebp - 036h], 0
je near ptr loc_834efe
loc_834cce:
mov dl, byte ptr [eax + 1]
test dl, dl
je near ptr loc_834efe
mov ecx, dword ptr [ebp + 018h]
mov cl, byte ptr [ecx]
cmp cl, byte ptr [eax]
jb short loc_834cea
db 03Ah,0CAh ; cmp cl, dl
jbe near ptr loc_834c52
loc_834cea:
add eax, ebx
cmp byte ptr [eax], 0
jne short loc_834cce
jmp near ptr loc_834efe
loc_834cf6:
push edi
push edi
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push 9
push dword ptr [ebp + 020h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
mov ebx, eax
mov dword ptr [ebp - 040h], ebx
cmp ebx, edi
je near ptr loc_834e7f
mov dword ptr [ebp - 4], edi
lea eax, [ebx + ebx*1]
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov eax, esp
mov dword ptr [ebp - 044h], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_834d51
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
and dword ptr [ebp - 044h], 0
or dword ptr [ebp - 4], 0FFFFFFFFh
mov ebx, dword ptr [ebp - 040h]
xor esi, esi
inc esi
xor edi, edi
loc_834d51:
mov eax, dword ptr [ebp - 044h]
cmp eax, edi
jne short loc_834d70
lea eax, [ebx + ebx*1]
push eax
call near ptr _malloc
pop ecx
mov dword ptr [ebp - 044h], eax
cmp eax, edi
je near ptr loc_834e7f
mov dword ptr [ebp - 020h], esi
loc_834d70:
push ebx
push eax
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push esi
push dword ptr [ebp + 020h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
test eax, eax
je near ptr loc_834e3b
push 0
push 0
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push 9
push dword ptr [ebp + 020h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
mov esi, eax
mov dword ptr [ebp - 048h], esi
test esi, esi
je near ptr loc_834e3b
mov dword ptr [ebp - 4], 1
lea eax, [esi + esi*1]
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov edi, esp
mov dword ptr [ebp - 04Ch], edi
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp short loc_834de7
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
call near ptr sub_8338f9
xor edi, edi
or dword ptr [ebp - 4], 0FFFFFFFFh
mov ebx, dword ptr [ebp - 040h]
mov esi, dword ptr [ebp - 048h]
loc_834de7:
test edi, edi
jne short loc_834e02
lea eax, [esi + esi*1]
push eax
call near ptr _malloc
pop ecx
mov edi, eax
test edi, edi
je short loc_834e3b
mov dword ptr [ebp - 024h], 1
loc_834e02:
push esi
push edi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push 1
push dword ptr [ebp + 020h]
call dword ptr ds:[__imp__MultiByteToWideChar@24]
test eax, eax
je short loc_834e2e
push esi
push edi
push ebx
push dword ptr [ebp - 044h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__CompareStringW@24]
mov dword ptr [ebp - 028h], eax
loc_834e2e:
cmp dword ptr [ebp - 024h], 0
je short loc_834e3b
push edi
call near ptr _free
pop ecx
loc_834e3b:
cmp dword ptr [ebp - 020h], 0
je short loc_834e4a
push dword ptr [ebp - 044h]
call near ptr _free
pop ecx
loc_834e4a:
mov eax, dword ptr [ebp - 028h]
jmp near ptr loc_834f00
loc_834e52:
mov dword ptr [ebp - 050h], edi
cmp dword ptr [ebp + 8], edi
jne short loc_834e62
mov eax, dword ptr ds:[unk_c9af30]
mov dword ptr [ebp + 8], eax
loc_834e62:
mov ebx, dword ptr [ebp + 020h]
cmp ebx, edi
jne short loc_834e6f
mov ebx, dword ptr ds:[unk_c9af40]
loc_834e6f:
push dword ptr [ebp + 8]
call near ptr sub_8344ca
pop ecx
mov esi, eax
cmp esi, -1
jne short loc_834e83
loc_834e7f:
xor eax, eax
jmp short loc_834f00
loc_834e83:
cmp esi, ebx
je short loc_834ed0
push 0
push 0
lea eax, [ebp + 014h]
push eax
push dword ptr [ebp + 010h]
push esi
push ebx
call near ptr sub_834513
add esp, 018h
mov edi, eax
test edi, edi
je short loc_834e7f
push 0
push 0
lea eax, [ebp + 01Ch]
push eax
push dword ptr [ebp + 018h]
push esi
push ebx
call near ptr sub_834513
add esp, 018h
mov dword ptr [ebp - 050h], eax
test eax, eax
jne short loc_834ec7
push edi
call near ptr _free
pop ecx
jmp short loc_834e7f
loc_834ec7:
mov dword ptr [ebp + 010h], edi
mov eax, dword ptr [ebp - 050h]
mov dword ptr [ebp + 018h], eax
loc_834ed0:
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__CompareStringA@24]
mov esi, eax
test edi, edi
je short loc_834efe
push edi
call near ptr _free
push dword ptr [ebp - 050h]
call near ptr _free
pop ecx
pop ecx
loc_834efe:
mov eax, esi
loc_834f00:
lea esp, [ebp - 05Ch]
mov ecx, dword ptr [ebp - 01Ch]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
call near ptr __SEH_epilog
ret
.text ends
end
