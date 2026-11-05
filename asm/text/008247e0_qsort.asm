.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _shortsort:near
public _qsort
public loc_824825
public loc_824847
public loc_82486f
public loc_824894
public loc_8248aa
public loc_8248c6
public loc_8248dc
public loc_8248f8
public loc_82490a
public loc_824910
public loc_824914
public loc_824930
public loc_824950
public loc_824966
public loc_824980
public loc_82499d
public loc_8249ac
public loc_8249b2
public loc_8249d0
public loc_8249ea
public loc_8249ee
public loc_824a16
public loc_824a2b
public loc_824a43
public loc_824a58
public loc_824a5c
.text segment byte public use32 'CODE'
_qsort:
mov eax, dword ptr [esp + 8]
sub esp, 0100h
cmp eax, 2
jb near ptr loc_824a5c
push ebx
push ebp
mov ebp, dword ptr [esp + 0114h]
test ebp, ebp
push esi
push edi
je near ptr loc_824a58
mov ebx, dword ptr [esp + 0114h]
lea esi, [eax - 1]
imul esi, ebp
add esi, ebx
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 014h], esi
loc_824825:
mov eax, esi
sub eax, ebx
xor edx, edx
div ebp
inc eax
cmp eax, 8
ja short loc_82486f
mov eax, dword ptr [esp + 0120h]
push eax
push ebp
push ebx
mov eax, esi
call near ptr _shortsort
add esp, 0Ch
loc_824847:
mov eax, dword ptr [esp + 018h]
dec eax
mov dword ptr [esp + 018h], eax
js near ptr loc_824a58
mov edx, dword ptr [esp + eax*4 + 020h]
mov eax, dword ptr [esp + eax*4 + 098h]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
mov ebx, edx
mov esi, eax
jmp short loc_824825
loc_82486f:
shr eax, 1
imul eax, ebp
add eax, ebx
mov edi, eax
push edi
push ebx
call dword ptr [esp + 0128h]
add esp, 8
test eax, eax
jle short loc_8248aa
cmp ebx, edi
mov eax, edi
je short loc_8248aa
mov ecx, ebx
sub ecx, edi
mov esi, ebp
loc_824894:
mov bl, byte ptr [eax]
mov dl, byte ptr [ecx + eax*1]
mov byte ptr [ecx + eax*1], bl
mov byte ptr [eax], dl
inc eax
dec esi
jne short loc_824894
mov ebx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
loc_8248aa:
push esi
push ebx
call dword ptr [esp + 0128h]
add esp, 8
test eax, eax
jle short loc_8248dc
cmp ebx, esi
mov eax, esi
je short loc_8248dc
mov ecx, ebx
sub ecx, esi
mov esi, ebp
loc_8248c6:
mov bl, byte ptr [eax]
mov dl, byte ptr [ecx + eax*1]
mov byte ptr [ecx + eax*1], bl
mov byte ptr [eax], dl
inc eax
dec esi
jne short loc_8248c6
mov ebx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
loc_8248dc:
push esi
push edi
call dword ptr [esp + 0128h]
add esp, 8
test eax, eax
jle short loc_82490a
cmp edi, esi
mov eax, esi
je short loc_82490a
mov ecx, edi
sub ecx, esi
mov esi, ebp
loc_8248f8:
mov bl, byte ptr [eax]
mov dl, byte ptr [ecx + eax*1]
mov byte ptr [ecx + eax*1], bl
mov byte ptr [eax], dl
inc eax
dec esi
jne short loc_8248f8
mov ebx, dword ptr [esp + 010h]
loc_82490a:
mov esi, dword ptr [esp + 014h]
mov edi, edi
loc_824910:
cmp edi, ebx
jbe short loc_824930
loc_824914:
add ebx, ebp
cmp ebx, edi
jae short loc_824930
push edi
push ebx
call dword ptr [esp + 0128h]
add esp, 8
test eax, eax
jle short loc_824914
cmp edi, ebx
ja short loc_824950
mov edi, edi
loc_824930:
mov eax, dword ptr [esp + 014h]
add ebx, ebp
cmp ebx, eax
ja short loc_824950
push edi
push ebx
call dword ptr [esp + 0128h]
add esp, 8
test eax, eax
jle short loc_824930
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_824950:
sub esi, ebp
cmp esi, edi
jbe short loc_824966
push edi
push esi
call dword ptr [esp + 0128h]
add esp, 8
test eax, eax
jg short loc_824950
loc_824966:
cmp ebx, esi
ja short loc_8249ac
mov eax, esi
je short loc_82499d
mov ecx, dword ptr [esp + 011Ch]
mov ebp, ebx
sub ebp, esi
mov dword ptr [esp + 01Ch], ecx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_824980:
mov cl, byte ptr [eax + ebp*1]
mov dl, byte ptr [eax]
mov byte ptr [eax + ebp*1], dl
mov byte ptr [eax], cl
mov ecx, dword ptr [esp + 01Ch]
inc eax
dec ecx
mov dword ptr [esp + 01Ch], ecx
jne short loc_824980
mov ebp, dword ptr [esp + 011Ch]
loc_82499d:
cmp edi, esi
jne near ptr loc_824910
mov edi, ebx
jmp near ptr loc_824910
loc_8249ac:
add esi, ebp
cmp edi, esi
jae short loc_8249d0
loc_8249b2:
sub esi, ebp
cmp esi, edi
jbe short loc_8249d0
push edi
push esi
call dword ptr [esp + 0128h]
add esp, 8
test eax, eax
je short loc_8249b2
cmp edi, esi
jb short loc_8249ea
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_8249d0:
mov eax, dword ptr [esp + 010h]
sub esi, ebp
cmp esi, eax
jbe short loc_8249ee
push edi
push esi
call dword ptr [esp + 0128h]
add esp, 8
test eax, eax
je short loc_8249d0
loc_8249ea:
mov eax, dword ptr [esp + 010h]
loc_8249ee:
mov edx, dword ptr [esp + 014h]
mov ecx, edx
mov edi, esi
sub ecx, ebx
sub edi, eax
cmp edi, ecx
jl short loc_824a2b
cmp eax, esi
jae short loc_824a16
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + ecx*4 + 020h], eax
mov dword ptr [esp + ecx*4 + 098h], esi
inc ecx
mov dword ptr [esp + 018h], ecx
loc_824a16:
cmp ebx, edx
jae near ptr loc_824847
mov esi, dword ptr [esp + 014h]
mov dword ptr [esp + 010h], ebx
jmp near ptr loc_824825
loc_824a2b:
cmp ebx, edx
jae short loc_824a43
mov ecx, dword ptr [esp + 018h]
mov dword ptr [esp + ecx*4 + 020h], ebx
mov dword ptr [esp + ecx*4 + 098h], edx
inc ecx
mov dword ptr [esp + 018h], ecx
loc_824a43:
cmp eax, esi
jae near ptr loc_824847
mov ebx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], esi
jmp near ptr loc_824825
loc_824a58:
pop edi
pop esi
pop ebp
pop ebx
loc_824a5c:
add esp, 0100h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
