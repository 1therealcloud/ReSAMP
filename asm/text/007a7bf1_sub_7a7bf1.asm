.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErr_17:byte
extern sub_7899a1:near
extern sub_7a6ed9:near
extern unk_8dd010:byte
public sub_7a7bf1
public loc_7a7c28
public loc_7a7c3c
public loc_7a7c49
public loc_7a7c5a
public loc_7a7c6b
public loc_7a7c73
public loc_7a7c86
public loc_7a7c90
public loc_7a7ca4
public loc_7a7cab
public loc_7a7cb7
public loc_7a7cba
public loc_7a7cc1
public loc_7a7cd0
public loc_7a7ceb
public loc_7a7cf8
public loc_7a7d14
public loc_7a7d1d
public loc_7a7d43
public loc_7a7d46
public loc_7a7d4b
public loc_7a7d60
public loc_7a7d62
.text segment byte public use32 'CODE'
sub_7a7bf1:
push ebp
mov ebp, esp
sub esp, 024h
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [edx]
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
mov ebx, dword ptr [esi + 010h]
push edi
mov edi, dword ptr [ecx + edx*4]
mov edx, dword ptr [edi]
mov edx, dword ptr [ebx + edx*4]
xor eax, eax
test byte ptr [edx + 4], 040h
mov dword ptr [ebp - 4], esi
je short loc_7a7c28
mov eax, dword ptr [ebp + 014h]
mov dword ptr [eax], 0E40000h
jmp near ptr loc_7a7d60
loc_7a7c28:
mov ebx, dword ptr [ebp + 010h]
xor edx, edx
inc edx
test ebx, 010000h
je short loc_7a7c3c
and dword ptr [ebp - 014h], 0
mov eax, edx
loc_7a7c3c:
test ebx, 020000h
je short loc_7a7c49
mov dword ptr [ebp + eax*4 - 014h], edx
inc eax
loc_7a7c49:
test ebx, 040000h
je short loc_7a7c5a
mov dword ptr [ebp + eax*4 - 014h], 2
inc eax
loc_7a7c5a:
test ebx, 080000h
je short loc_7a7c6b
mov dword ptr [ebp + eax*4 - 014h], 3
inc eax
loc_7a7c6b:
cmp dword ptr [ebp + 0Ch], eax
jbe short loc_7a7c73
mov dword ptr [ebp + 0Ch], eax
loc_7a7c73:
mov ebx, dword ptr [esi + 090h]
shl ebx, 01Eh
sar ebx, 01Fh
je short loc_7a7c86
or eax, 0FFFFFFFFh
jmp short loc_7a7cba
loc_7a7c86:
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
jbe short loc_7a7cb7
mov esi, dword ptr [edi + 0Ch]
loc_7a7c90:
mov edx, dword ptr [ebp + 8]
mov edx, dword ptr [edx + eax*4]
mov edx, dword ptr [ecx + edx*4]
cmp esi, dword ptr [edx + 0Ch]
jne short loc_7a7ca4
inc eax
cmp eax, dword ptr [ebp + 0Ch]
jb short loc_7a7c90
loc_7a7ca4:
cmp eax, dword ptr [ebp + 0Ch]
jae short loc_7a7cb7
xor eax, eax
loc_7a7cab:
mov dword ptr [ebp + eax*4 - 024h], eax
inc eax
cmp eax, 4
jb short loc_7a7cab
jmp short loc_7a7cc1
loc_7a7cb7:
mov eax, dword ptr [edi + 0Ch]
loc_7a7cba:
lea edi, [ebp - 024h]
stosd
stosd
stosd
stosd
loc_7a7cc1:
xor eax, eax
cmp dword ptr [ebp + 0Ch], eax
jbe short loc_7a7ceb
mov edx, dword ptr [ebp + 8]
lea esi, [ebp - 014h]
sub edx, esi
loc_7a7cd0:
mov edi, dword ptr [ebp + eax*4 - 014h]
lea esi, [edx + eax*4]
mov esi, dword ptr [ebp + esi*1 - 014h]
mov esi, dword ptr [ecx + esi*4]
mov esi, dword ptr [esi + 0Ch]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + edi*4 - 024h], esi
jb short loc_7a7cd0
loc_7a7ceb:
test ebx, ebx
je short loc_7a7d43
mov edi, offset unk_8dd010
xor esi, esi
mov ebx, edi
loc_7a7cf8:
mov ecx, dword ptr [ebp - 4]
push ebx
lea eax, [ebp - 024h]
push eax
call near ptr sub_7a6ed9
test eax, eax
jne short loc_7a7d14
inc esi
add ebx, 010h
cmp esi, 8
jb short loc_7a7cf8
jmp short loc_7a7d1d
loc_7a7d14:
shl esi, 4
add esi, edi
mov eax, esi
jne short loc_7a7d46
loc_7a7d1d:
mov eax, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + 098h]
push offset aInternalErr_17
push 012D2h
push dword ptr [ecx + 034h]
push eax
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7a7d62
loc_7a7d43:
lea eax, [ebp - 024h]
loc_7a7d46:
push 010h
xor edx, edx
pop ecx
loc_7a7d4b:
mov esi, dword ptr [eax]
shl esi, cl
add eax, 4
or edx, esi
inc ecx
inc ecx
cmp ecx, 018h
jb short loc_7a7d4b
mov eax, dword ptr [ebp + 014h]
mov dword ptr [eax], edx
loc_7a7d60:
xor eax, eax
loc_7a7d62:
pop edi
pop esi
pop ebx
leave
ret 010h
.text ends
end
