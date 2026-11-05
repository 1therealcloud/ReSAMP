.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7aeeca
public loc_7aef03
public loc_7aef14
public loc_7aef33
public loc_7aef42
public loc_7aef67
public loc_7aefa1
public loc_7aefad
public loc_7aefbf
public loc_7aeff8
public loc_7aeffb
public loc_7af013
public loc_7af021
public loc_7af02c
public loc_7af03e
public loc_7af057
public loc_7af079
public loc_7af095
public loc_7af098
public loc_7af0ac
public loc_7af0b6
public loc_7af0d1
public loc_7af0dd
public loc_7af0e5
public loc_7af10c
public loc_7af11a
public loc_7af11c
public loc_7af11d
.text segment byte public use32 'CODE'
sub_7aeeca:
push ebp
mov ebp, esp
sub esp, 030h
push esi
mov esi, dword ptr [ebp + 0Ch]
mov eax, dword ptr [esi + 010h]
mov eax, dword ptr [eax]
mov edx, ecx
mov ecx, dword ptr [edx + 014h]
mov dword ptr [ebp - 020h], eax
mov eax, dword ptr [ecx + eax*4]
push edi
mov edi, dword ptr [eax + 02Ch]
mov dword ptr [ebp - 010h], edi
mov edi, dword ptr [eax + 038h]
cmp edi, -1
mov dword ptr [ebp - 018h], edx
mov dword ptr [ebp - 01Ch], ecx
mov dword ptr [ebp - 014h], edi
jne short loc_7aef03
xor eax, eax
jmp near ptr loc_7af11d
loc_7aef03:
and dword ptr [ebp - 4], 0
cmp dword ptr [esi + 4], 0
push ebx
jbe short loc_7aef42
mov eax, dword ptr [esi + 8]
mov dword ptr [ebp - 8], eax
loc_7aef14:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov ebx, dword ptr [edx + 060h]
cmp ebx, dword ptr [eax]
jne short loc_7aef33
mov eax, dword ptr [eax + 034h]
cmp eax, dword ptr [ebp - 010h]
jbe short loc_7aef33
cmp eax, edi
jb near ptr loc_7af11a
loc_7aef33:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add dword ptr [ebp - 8], 4
cmp eax, dword ptr [esi + 4]
jb short loc_7aef14
loc_7aef42:
mov eax, dword ptr [edx + 018h]
mov eax, dword ptr [eax + edi*4]
mov edx, dword ptr [eax]
cmp dword ptr [ebp + 8], edx
mov dword ptr [ebp - 0Ch], edx
jne near ptr loc_7af11a
mov ebx, dword ptr [esi + 0Ch]
and dword ptr [ebp - 4], 0
test ebx, ebx
jbe short loc_7aefbf
mov edx, dword ptr [esi + 010h]
mov dword ptr [ebp - 8], edx
loc_7aef67:
mov edx, dword ptr [ebp - 8]
mov edx, dword ptr [edx]
mov edx, dword ptr [ecx + edx*4]
cmp dword ptr [edx + 038h], edi
jne near ptr loc_7af11a
cmp dword ptr [edx + 03Ch], edi
jne near ptr loc_7af11a
cmp ebx, 1
jne short loc_7aefa1
mov edi, dword ptr [ebp + 8]
and edi, 0FFFFFFh
imul edi, dword ptr [ebp + 018h]
cmp dword ptr [edx + 040h], edi
jne near ptr loc_7af11a
mov edi, dword ptr [ebp - 014h]
jmp short loc_7aefad
loc_7aefa1:
mov ebx, dword ptr [ebp + 018h]
cmp dword ptr [edx + 040h], ebx
jne near ptr loc_7af11a
loc_7aefad:
inc dword ptr [ebp - 4]
mov ebx, dword ptr [esi + 0Ch]
add dword ptr [ebp - 8], 4
cmp dword ptr [ebp - 4], ebx
mov edx, dword ptr [ebp - 0Ch]
jb short loc_7aef67
loc_7aefbf:
and edx, 0FFFFFFh
cmp dword ptr [eax + 0Ch], edx
mov dword ptr [ebp + 8], edx
jne near ptr loc_7af11a
mov edi, dword ptr [eax + 4]
mov ebx, edx
imul ebx, dword ptr [ebp + 014h]
cmp edi, ebx
ja near ptr loc_7af11a
and dword ptr [ebp - 4], 0
test edi, edi
jbe short loc_7af021
mov edi, dword ptr [ebp - 018h]
mov edi, dword ptr [edi + 060h]
mov ebx, dword ptr [eax + 8]
mov dword ptr [ebp + 018h], edi
jmp short loc_7aeffb
loc_7aeff8:
mov ecx, dword ptr [ebp - 01Ch]
loc_7aeffb:
mov edi, dword ptr [ebx]
mov ecx, dword ptr [ecx + edi*4]
mov edi, dword ptr [ebp + 018h]
cmp edi, dword ptr [ecx]
jne short loc_7af013
mov edi, dword ptr [ebp - 010h]
cmp dword ptr [ecx + 02Ch], edi
ja near ptr loc_7af11a
loc_7af013:
inc dword ptr [ebp - 4]
mov edi, dword ptr [eax + 4]
add ebx, 4
cmp dword ptr [ebp - 4], edi
jb short loc_7aeff8
loc_7af021:
and dword ptr [ebp - 4], 0
test edi, edi
jbe short loc_7af03e
mov ecx, dword ptr [eax + 8]
loc_7af02c:
mov ebx, dword ptr [ecx]
cmp ebx, dword ptr [ebp - 020h]
je short loc_7af03e
inc dword ptr [ebp - 4]
add ecx, 4
cmp dword ptr [ebp - 4], edi
jb short loc_7af02c
loc_7af03e:
cmp dword ptr [ebp - 4], edi
je near ptr loc_7af11a
cmp dword ptr [ebp - 4], edx
jb short loc_7af079
xor ebx, ebx
test edx, edx
jbe short loc_7af079
mov esi, edx
shl esi, 2
loc_7af057:
mov ecx, dword ptr [eax + 8]
lea edx, [ecx + ebx*4]
mov ecx, dword ptr [esi + ecx*1]
mov edi, dword ptr [edx]
mov dword ptr [edx], ecx
mov ecx, dword ptr [eax + 8]
mov dword ptr [esi + ecx*1], edi
inc ebx
add esi, 4
cmp ebx, dword ptr [ebp + 8]
jb short loc_7af057
mov edx, dword ptr [ebp + 8]
mov esi, dword ptr [ebp + 0Ch]
loc_7af079:
cmp dword ptr [esi + 0Ch], 1
jbe near ptr loc_7af10c
mov ebx, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 4]
lea ecx, [ebx + ecx*4]
cmp ebx, ecx
mov dword ptr [ebp - 01Ch], ecx
jae short loc_7af10c
jmp short loc_7af098
loc_7af095:
mov esi, dword ptr [ebp + 0Ch]
loc_7af098:
test edx, edx
jbe short loc_7af0e5
mov ecx, dword ptr [esi + 010h]
mov dword ptr [ebp - 020h], ecx
mov ecx, dword ptr [eax + 8]
mov esi, ebx
sub ecx, ebx
mov dword ptr [ebp - 010h], edx
loc_7af0ac:
mov edx, dword ptr [ebp - 020h]
and dword ptr [ebp + 018h], 0
mov dword ptr [ebp + 014h], edx
loc_7af0b6:
mov edx, dword ptr [ecx + esi*1]
mov edi, dword ptr [ebp + 014h]
cmp dword ptr [edi], edx
je short loc_7af0d1
inc dword ptr [ebp + 018h]
mov edx, dword ptr [ebp + 8]
add dword ptr [ebp + 014h], 4
cmp dword ptr [ebp + 018h], edx
jb short loc_7af0b6
jmp short loc_7af0dd
loc_7af0d1:
mov edx, dword ptr [esi]
mov edi, dword ptr [ebp + 018h]
mov dword ptr [ebp + edi*4 - 030h], edx
mov edx, dword ptr [ebp + 8]
loc_7af0dd:
add esi, 4
dec dword ptr [ebp - 010h]
jne short loc_7af0ac
loc_7af0e5:
mov ecx, edx
shl ecx, 2
mov edx, ecx
shr ecx, 2
mov edi, ebx
lea esi, [ebp - 030h]
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp + 8]
and ecx, 3
rep movsb
mov ecx, edx
shl ecx, 2
add ebx, ecx
cmp ebx, dword ptr [ebp - 01Ch]
jb short loc_7af095
loc_7af10c:
mov ecx, dword ptr [ebp + 010h]
test ecx, ecx
je short loc_7af11c
mov edx, dword ptr [ebp - 014h]
mov dword ptr [ecx], edx
jmp short loc_7af11c
loc_7af11a:
xor eax, eax
loc_7af11c:
pop ebx
loc_7af11d:
pop edi
pop esi
leave
ret 014h
.text ends
end
