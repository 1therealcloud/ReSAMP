.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErrorT:byte
extern sub_7899a1:near
public sub_7a10f3
public loc_7a110d
public loc_7a116d
public loc_7a117e
public loc_7a1199
public loc_7a11a7
public loc_7a11b5
public loc_7a11bd
public loc_7a11c2
public loc_7a11c5
public loc_7a11d2
public loc_7a11eb
public loc_7a1205
public loc_7a122b
public loc_7a1234
public loc_7a123e
public loc_7a1240
public loc_7a1247
public loc_7a124c
.text segment byte public use32 'CODE'
sub_7a10f3:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
xor ebx, ebx
cmp dword ptr [ebp + 010h], ebx
push esi
push edi
mov dword ptr [ebp - 0Ch], ecx
jbe near ptr loc_7a123e
mov ecx, dword ptr [ebp + 8]
loc_7a110d:
mov eax, dword ptr [ebp + 0Ch]
mov edi, dword ptr [eax + ebx*4]
xor esi, esi
cmp edi, esi
je near ptr loc_7a1234
mov eax, dword ptr [edi]
cmp eax, esi
je near ptr loc_7a1234
mov edx, eax
and edx, 0FF000000h
and eax, 0FFFFFFh
cmp edx, 040000000h
je short loc_7a11b5
cmp edx, 044000000h
je short loc_7a11b5
cmp edx, 048000000h
je short loc_7a11b5
cmp edx, 04C000000h
je short loc_7a11b5
cmp edx, 0E1000000h
je short loc_7a11bd
xor edx, edx
cmp dword ptr [ebp + 018h], esi
mov dword ptr [ebp - 4], edx
jbe near ptr loc_7a1234
mov eax, dword ptr [edi + 4]
loc_7a116d:
and dword ptr [ebp + 8], 0
test eax, eax
jbe short loc_7a11a7
mov eax, dword ptr [ebp + 014h]
mov esi, dword ptr [eax + edx*4]
mov edx, dword ptr [edi + 8]
loc_7a117e:
cmp dword ptr [edx], esi
jne short loc_7a1199
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
je short loc_7a1199
cmp ecx, ebx
jae short loc_7a1199
cmp dword ptr [eax], 0
jne near ptr loc_7a1247
loc_7a1199:
inc dword ptr [ebp + 8]
mov eax, dword ptr [edi + 4]
add edx, 4
cmp dword ptr [ebp + 8], eax
jb short loc_7a117e
loc_7a11a7:
mov edx, dword ptr [ebp - 4]
inc edx
cmp edx, dword ptr [ebp + 018h]
mov dword ptr [ebp - 4], edx
jb short loc_7a116d
jmp short loc_7a1234
loc_7a11b5:
cmp edx, 0E1000000h
jne short loc_7a11c2
loc_7a11bd:
mov dword ptr [ebp - 4], esi
jmp short loc_7a11c5
loc_7a11c2:
mov dword ptr [ebp - 4], eax
loc_7a11c5:
xor edx, edx
cmp dword ptr [ebp + 018h], esi
mov dword ptr [ebp - 8], edx
jbe short loc_7a1234
mov eax, dword ptr [edi + 4]
loc_7a11d2:
mov esi, dword ptr [ebp - 4]
cmp esi, eax
mov dword ptr [ebp + 8], esi
jae short loc_7a122b
mov eax, dword ptr [ebp + 014h]
mov eax, dword ptr [eax + edx*4]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [edi + 8]
lea edx, [eax + esi*4]
loc_7a11eb:
mov esi, dword ptr [edx]
cmp esi, dword ptr [ebp - 010h]
jne short loc_7a1205
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + ecx*4]
test eax, eax
je short loc_7a1205
cmp ecx, ebx
jae short loc_7a1205
cmp dword ptr [eax], 0
jne short loc_7a1247
loc_7a1205:
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + esi*4]
test byte ptr [eax + 022h], 0Fh
jne short loc_7a124c
cmp dword ptr [eax + 024h], -1
jne short loc_7a124c
inc dword ptr [ebp + 8]
mov eax, dword ptr [edi + 4]
add edx, 4
cmp dword ptr [ebp + 8], eax
jb short loc_7a11eb
mov edx, dword ptr [ebp - 8]
loc_7a122b:
inc edx
cmp edx, dword ptr [ebp + 018h]
mov dword ptr [ebp - 8], edx
jb short loc_7a11d2
loc_7a1234:
inc ebx
cmp ebx, dword ptr [ebp + 010h]
jb near ptr loc_7a110d
loc_7a123e:
xor eax, eax
loc_7a1240:
pop edi
pop esi
pop ebx
leave
ret 014h
loc_7a1247:
xor eax, eax
inc eax
jmp short loc_7a1240
loc_7a124c:
push offset aInternalErrorT
push 012C6h
push 0
push dword ptr [ebp - 0Ch]
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7a1240
.text ends
end
