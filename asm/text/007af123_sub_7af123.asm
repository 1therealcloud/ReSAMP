.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7af123
public loc_7af163
public loc_7af169
public loc_7af19b
public loc_7af1ba
public loc_7af1c3
public loc_7af1d2
public loc_7af1dd
public loc_7af1e5
public loc_7af206
public loc_7af220
public loc_7af228
public loc_7af25e
public loc_7af26a
public loc_7af284
public loc_7af287
public loc_7af292
public loc_7af2a6
public loc_7af2b1
public loc_7af2b4
public loc_7af2cf
public loc_7af2d5
public loc_7af2e3
public loc_7af2e6
public loc_7af2ec
.text segment byte public use32 'CODE'
sub_7af123:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
mov ebx, dword ptr [ebp + 0Ch]
push esi
mov esi, dword ptr [ebx]
and esi, 0FFFFFFh
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 8], esi
je near ptr loc_7af2e3
mov eax, dword ptr [ebx + 4]
xor edx, edx
div esi
mov edx, eax
test edx, edx
mov dword ptr [ebp - 01Ch], edx
jbe near ptr loc_7af2cf
and dword ptr [ebp - 0Ch], 0
push edi
mov edi, dword ptr [ebp + 010h]
mov dword ptr [ebp - 014h], edx
jmp short loc_7af169
loc_7af163:
mov ecx, dword ptr [ebp - 4]
mov ebx, dword ptr [ebp + 0Ch]
loc_7af169:
mov edx, dword ptr [ebx + 8]
mov eax, dword ptr [ebp - 0Ch]
mov edx, dword ptr [eax + edx*1]
mov ebx, dword ptr [ecx + 014h]
mov edx, dword ptr [ebx + edx*4]
mov ebx, dword ptr [edx + 038h]
mov edx, dword ptr [edx + 02Ch]
cmp edx, -1
mov dword ptr [ebp - 018h], ebx
je near ptr loc_7af2b1
test esi, esi
mov ecx, dword ptr [ecx + 018h]
mov ebx, dword ptr [ecx + edx*4]
mov dword ptr [edi], ebx
jbe short loc_7af1e5
mov ecx, eax
mov dword ptr [ebp - 010h], esi
loc_7af19b:
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [ecx + eax*1]
mov esi, dword ptr [ebp - 4]
mov esi, dword ptr [esi + 014h]
mov esi, dword ptr [esi + eax*4]
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 060h]
cmp eax, dword ptr [esi]
je short loc_7af1ba
and dword ptr [edi], 0
loc_7af1ba:
cmp dword ptr [esi + 020h], 0
je short loc_7af1c3
and dword ptr [edi], 0
loc_7af1c3:
mov eax, dword ptr [esi + 034h]
cmp eax, edx
jbe short loc_7af1d2
cmp eax, dword ptr [ebp - 018h]
jae short loc_7af1d2
and dword ptr [edi], 0
loc_7af1d2:
mov eax, dword ptr [esi + 038h]
cmp eax, dword ptr [esi + 03Ch]
je short loc_7af1dd
and dword ptr [edi], 0
loc_7af1dd:
add ecx, 4
dec dword ptr [ebp - 010h]
jne short loc_7af19b
loc_7af1e5:
cmp dword ptr [edi], 0
je near ptr loc_7af2b4
mov eax, dword ptr [ebp + 8]
cmp eax, dword ptr [ebx]
jne near ptr loc_7af2b1
mov ecx, dword ptr [ebp - 8]
test ecx, ecx
jbe short loc_7af228
mov eax, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 010h], ecx
loc_7af206:
mov ecx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ecx + 8]
mov esi, dword ptr [ebp - 4]
mov ecx, dword ptr [eax + ecx*1]
mov esi, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + ecx*4]
cmp dword ptr [ecx + 02Ch], edx
je short loc_7af220
and dword ptr [edi], 0
loc_7af220:
add eax, 4
dec dword ptr [ebp - 010h]
jne short loc_7af206
loc_7af228:
cmp dword ptr [edi], 0
je near ptr loc_7af2b4
mov edx, dword ptr [ebx]
and edx, 0FFFFFFh
cmp dword ptr [ebx + 0Ch], edx
jne short loc_7af2b1
imul edx, dword ptr [ebp + 014h]
cmp dword ptr [ebx + 4], edx
ja short loc_7af2b1
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 4]
xor esi, esi
test eax, eax
jbe short loc_7af26a
mov ecx, dword ptr [ebx + 010h]
mov edx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ecx]
mov edx, dword ptr [edx + 8]
loc_7af25e:
cmp dword ptr [edx], ecx
je short loc_7af26a
inc esi
add edx, 4
cmp esi, eax
jb short loc_7af25e
loc_7af26a:
cmp esi, eax
je short loc_7af2b1
mov edx, dword ptr [ebx + 0Ch]
cmp edx, 1
jbe short loc_7af2b4
mov ecx, dword ptr [ebp - 8]
cmp edx, ecx
jne short loc_7af284
lea edx, [esi + ecx*1]
cmp edx, eax
jbe short loc_7af287
loc_7af284:
and dword ptr [edi], 0
loc_7af287:
xor eax, eax
test ecx, ecx
jbe short loc_7af2b4
mov edx, esi
shl edx, 2
loc_7af292:
mov ecx, dword ptr [ebx + 010h]
mov esi, dword ptr [ebp + 0Ch]
mov esi, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + eax*4]
cmp ecx, dword ptr [edx + esi*1]
je short loc_7af2a6
and dword ptr [edi], 0
loc_7af2a6:
inc eax
add edx, 4
cmp eax, dword ptr [ebp - 8]
jb short loc_7af292
jmp short loc_7af2b4
loc_7af2b1:
and dword ptr [edi], 0
loc_7af2b4:
mov esi, dword ptr [ebp - 8]
mov eax, esi
shl eax, 2
add dword ptr [ebp - 0Ch], eax
add edi, 4
dec dword ptr [ebp - 014h]
jne near ptr loc_7af163
mov edx, dword ptr [ebp - 01Ch]
pop edi
loc_7af2cf:
xor eax, eax
test edx, edx
jbe short loc_7af2e3
loc_7af2d5:
mov ecx, dword ptr [ebp + 010h]
cmp dword ptr [ecx + eax*4], 0
jne short loc_7af2ec
inc eax
cmp eax, edx
jb short loc_7af2d5
loc_7af2e3:
xor eax, eax
inc eax
loc_7af2e6:
pop esi
pop ebx
leave
ret 010h
loc_7af2ec:
xor eax, eax
jmp short loc_7af2e6
.text ends
end
