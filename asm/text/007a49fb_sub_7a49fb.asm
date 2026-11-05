.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCannotMapSwizz:byte
extern sub_7899a1:near
extern sub_79de5e:near
extern unk_8dcf40:byte
extern unk_8dcf60:byte
extern unk_8dcf70:byte
extern unk_8dcf80:byte
public sub_7a49fb
public loc_7a4a1e
public loc_7a4a2b
public loc_7a4a3c
public loc_7a4a4d
public loc_7a4a56
public loc_7a4a71
public loc_7a4a8e
public loc_7a4aa6
public loc_7a4ac2
public loc_7a4ac9
public loc_7a4aef
public loc_7a4b3f
public loc_7a4b46
public loc_7a4b5d
.text segment byte public use32 'CODE'
sub_7a49fb:
push ebp
mov ebp, esp
sub esp, 024h
mov edx, dword ptr [ebp + 010h]
push ebx
mov ebx, ecx
xor ecx, ecx
push esi
xor eax, eax
inc ecx
test edx, 010000h
push edi
mov dword ptr [ebp - 4], ebx
je short loc_7a4a1e
mov dword ptr [ebp - 014h], eax
mov eax, ecx
loc_7a4a1e:
test edx, 020000h
je short loc_7a4a2b
mov dword ptr [ebp + eax*4 - 014h], ecx
inc eax
loc_7a4a2b:
test edx, 040000h
je short loc_7a4a3c
mov dword ptr [ebp + eax*4 - 014h], 2
inc eax
loc_7a4a3c:
test edx, 080000h
je short loc_7a4a4d
mov dword ptr [ebp + eax*4 - 014h], 3
inc eax
loc_7a4a4d:
mov esi, dword ptr [ebp + 0Ch]
cmp esi, eax
jbe short loc_7a4a56
mov esi, eax
loc_7a4a56:
or eax, 0FFFFFFFFh
lea edi, [ebp - 024h]
stosd
stosd
stosd
xor ecx, ecx
test esi, esi
stosd
jbe short loc_7a4a8e
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [ebx + 014h]
lea edi, [ebp - 014h]
sub eax, edi
loc_7a4a71:
mov ebx, dword ptr [ebp + ecx*4 - 014h]
lea edi, [eax + ecx*4]
mov edi, dword ptr [ebp + edi*1 - 014h]
mov edi, dword ptr [edx + edi*4]
mov edi, dword ptr [edi + 0Ch]
inc ecx
cmp ecx, esi
mov dword ptr [ebp + ebx*4 - 024h], edi
jb short loc_7a4a71
mov ebx, dword ptr [ebp - 4]
loc_7a4a8e:
mov eax, dword ptr [ebx + 030h]
and eax, 0FFFFh
cmp eax, 0104h
jne short loc_7a4aef
mov edi, offset unk_8dcf40
xor esi, esi
mov ebx, edi
loc_7a4aa6:
mov ecx, dword ptr [ebp - 4]
push ebx
lea eax, [ebp - 024h]
push eax
call near ptr sub_79de5e
test eax, eax
jne short loc_7a4ac2
inc esi
add ebx, 010h
cmp esi, 5
jb short loc_7a4aa6
jmp short loc_7a4ac9
loc_7a4ac2:
shl esi, 4
add esi, edi
jne short loc_7a4b3f
loc_7a4ac9:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 098h]
push offset aCannotMapSwizz
push 011B5h
push dword ptr [ecx + 034h]
push eax
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7a4b5d
loc_7a4aef:
mov esi, offset unk_8dcf70
push esi
lea eax, [ebp - 024h]
push eax
mov ecx, ebx
call near ptr sub_79de5e
test eax, eax
jne short loc_7a4b3f
mov esi, offset unk_8dcf80
push esi
lea eax, [ebp - 024h]
push eax
mov ecx, ebx
call near ptr sub_79de5e
test eax, eax
jne short loc_7a4b3f
mov edi, offset unk_8dcf60
push edi
lea eax, [ebp - 024h]
push eax
mov ecx, ebx
call near ptr sub_79de5e
test eax, eax
je short loc_7a4b3f
mov eax, dword ptr [ebp + 010h]
and eax, 0F0000h
cmp eax, 080000h
jne short loc_7a4b3f
mov esi, edi
loc_7a4b3f:
push 010h
xor edx, edx
pop ecx
mov eax, esi
loc_7a4b46:
mov esi, dword ptr [eax]
shl esi, cl
add eax, 4
or edx, esi
inc ecx
inc ecx
cmp ecx, 018h
jb short loc_7a4b46
mov eax, dword ptr [ebp + 014h]
mov dword ptr [eax], edx
xor eax, eax
loc_7a4b5d:
pop edi
pop esi
pop ebx
leave
ret 010h
.text ends
end
