.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_789180
public loc_78918f
public loc_7891ab
public loc_7891b1
public loc_7891b8
public loc_7891e4
public loc_7891ea
public loc_7891f6
public loc_789225
public loc_78922c
public loc_789232
public loc_78923c
public loc_78926d
public loc_789278
public loc_78929a
.text segment byte public use32 'CODE'
sub_789180:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
xor edx, edx
cmp dword ptr [ecx + 4], edx
push esi
push edi
jbe short loc_7891b1
loc_78918f:
mov eax, dword ptr [ecx + 010h]
mov eax, dword ptr [eax + edx*4]
mov esi, dword ptr [eax + 4]
mov edi, esi
and edi, dword ptr [ebp + 0Ch]
cmp edi, dword ptr [ebp + 0Ch]
jne short loc_7891ab
test dword ptr [ebp + 010h], esi
jne short loc_7891ab
and dword ptr [eax + 8], 0
loc_7891ab:
inc edx
cmp edx, dword ptr [ecx + 4]
jb short loc_78918f
loc_7891b1:
xor edi, edi
cmp dword ptr [ecx + 8], edi
jbe short loc_7891ea
loc_7891b8:
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax + edi*4]
mov esi, dword ptr [ecx + 010h]
mov eax, dword ptr [edx]
mov eax, dword ptr [esi + eax*4]
mov esi, dword ptr [eax + 4]
mov ebx, esi
and ebx, dword ptr [ebp + 0Ch]
cmp ebx, dword ptr [ebp + 0Ch]
jne short loc_7891e4
test dword ptr [ebp + 010h], esi
jne short loc_7891e4
mov edx, dword ptr [edx + 8]
inc edx
cmp dword ptr [eax + 8], edx
ja short loc_7891e4
mov dword ptr [eax + 8], edx
loc_7891e4:
inc edi
cmp edi, dword ptr [ecx + 8]
jb short loc_7891b8
loc_7891ea:
xor edi, edi
xor esi, esi
cmp dword ptr [ecx + 4], edi
mov dword ptr [ebp - 8], edi
jbe short loc_789232
loc_7891f6:
mov eax, dword ptr [ecx + 010h]
mov eax, dword ptr [eax + edi*4]
mov edx, dword ptr [eax + 4]
mov ebx, edx
and ebx, dword ptr [ebp + 0Ch]
cmp ebx, dword ptr [ebp + 0Ch]
jne short loc_78922c
mov ebx, dword ptr [ebp + 010h]
db 085h,0D3h ; test ebx, edx
jne short loc_78922c
test dh, 2
mov ebx, dword ptr [ebp + 8]
mov dword ptr [eax + 010h], esi
mov dword ptr [eax + 018h], ebx
je short loc_789225
mov dword ptr [ebp - 8], 1
loc_789225:
add esi, dword ptr [eax + 8]
and dword ptr [eax + 8], 0
loc_78922c:
inc edi
cmp edi, dword ptr [ecx + 4]
jb short loc_7891f6
loc_789232:
and dword ptr [ebp - 4], 0
cmp dword ptr [ecx + 8], 0
jbe short loc_789278
loc_78923c:
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [eax + edx*4]
mov edi, dword ptr [ecx + 010h]
mov edx, dword ptr [eax]
mov edx, dword ptr [edi + edx*4]
mov edi, dword ptr [edx + 4]
and edi, dword ptr [ebp + 0Ch]
cmp edi, dword ptr [ebp + 0Ch]
jne short loc_78926d
mov edi, dword ptr [edx + 4]
mov ebx, dword ptr [ebp + 010h]
db 085h,0FBh ; test ebx, edi
jne short loc_78926d
mov edi, dword ptr [edx + 018h]
mov dword ptr [eax], edi
mov edx, dword ptr [edx + 010h]
add dword ptr [eax + 8], edx
loc_78926d:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ecx + 8]
jb short loc_78923c
loc_789278:
mov eax, dword ptr [ebp + 8]
mov edx, dword ptr [ecx + 010h]
shl eax, 2
cmp dword ptr [ebp - 8], 0
mov edx, dword ptr [eax + edx*1]
pop edi
mov dword ptr [edx + 8], esi
pop esi
pop ebx
je short loc_78929a
mov ecx, dword ptr [ecx + 010h]
mov eax, dword ptr [eax + ecx*1]
or byte ptr [eax + 5], 2
loc_78929a:
xor eax, eax
leave
ret 0Ch
.text ends
end
