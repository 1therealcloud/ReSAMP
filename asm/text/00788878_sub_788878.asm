.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7858b1:near
extern sub_7858e9:near
extern sub_7887fd:near
public sub_788878
public loc_78889f
public loc_7888e9
public loc_788901
public loc_788922
public loc_788951
public loc_78897b
public loc_788991
public loc_7889a2
public loc_7889c1
public loc_7889db
public loc_7889f2
public loc_788a01
public loc_788a03
.text segment byte public use32 'CODE'
sub_788878:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp + 8]
push esi
mov esi, dword ptr [eax + ecx*4]
push edi
xor edi, edi
cmp dword ptr [esi + 024h], edi
mov dword ptr [ebp - 4], ebx
jne near ptr loc_788a01
cmp dword ptr [esi + 014h], edi
jbe short loc_7888e9
loc_78889f:
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [ebx + 018h]
and dword ptr [ebp - 0Ch], 0
lea eax, [eax + edi*4]
mov ecx, dword ptr [eax]
mov ebx, dword ptr [edx + ecx*4]
and dword ptr [ebp - 8], 0
push dword ptr [eax]
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp - 0Ch]
push eax
lea eax, [ebp - 8]
push eax
push ebx
call near ptr sub_7887fd
test eax, eax
jl near ptr loc_788a03
mov eax, dword ptr [ebp - 8]
lea ecx, [eax + 1]
mov eax, dword ptr [ebp - 0Ch]
xor edx, edx
div ecx
inc edi
mov dword ptr [ebx + 02Ch], eax
cmp edi, dword ptr [esi + 014h]
mov ebx, dword ptr [ebp - 4]
jb short loc_78889f
loc_7888e9:
push ebx
push dword ptr [esi + 014h]
push dword ptr [esi + 018h]
push offset sub_7858b1
call near ptr sub_7858e9
xor edi, edi
cmp dword ptr [esi + 014h], edi
jbe short loc_788922
loc_788901:
push dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 018h]
push dword ptr [ebp + 0Ch]
mov ecx, ebx
push dword ptr [eax + edi*4]
call near ptr sub_788878
test eax, eax
jl near ptr loc_788a03
inc edi
cmp edi, dword ptr [esi + 014h]
jb short loc_788901
loc_788922:
cmp dword ptr [esi + 024h], 0
jne near ptr loc_788a01
mov eax, dword ptr [ebp + 010h]
mov edx, dword ptr [ebp + 8]
mov edi, dword ptr [ebp + 0Ch]
and dword ptr [ebp - 4], 0
mov dword ptr [esi + 024h], 1
mov ecx, dword ptr [eax]
mov dword ptr [edi + ecx*4], edx
inc dword ptr [eax]
cmp dword ptr [esi + 014h], 0
jbe near ptr loc_788a01
loc_788951:
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [esi + 018h]
mov ecx, dword ptr [ecx + edx*4]
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ecx + 01Ch]
and dword ptr [ebp + 8], 0
or edi, 0FFFFFFFFh
test edx, edx
jbe near ptr loc_7889f2
mov ecx, dword ptr [ecx + 020h]
mov dword ptr [ebp - 0Ch], ecx
mov dword ptr [ebp - 8], ecx
loc_78897b:
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
cmp dword ptr [ecx + 024h], 0
jne short loc_788991
cmp edi, -1
jne short loc_7889a2
mov edi, dword ptr [ebp + 8]
loc_788991:
inc dword ptr [ebp + 8]
add dword ptr [ebp - 8], 4
cmp dword ptr [ebp + 8], edx
jb short loc_78897b
cmp edi, -1
je short loc_7889f2
loc_7889a2:
cmp dword ptr [ebp + 8], edx
jne short loc_7889f2
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ecx + edi*4]
mov ecx, dword ptr [eax + edx*4]
mov edi, dword ptr [ecx + 014h]
and dword ptr [ebp + 8], 0
test edi, edi
jbe short loc_7889db
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [ebp - 8], ecx
loc_7889c1:
mov ecx, dword ptr [ebp - 8]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
cmp dword ptr [ecx + 024h], 0
je short loc_7889db
inc dword ptr [ebp + 8]
add dword ptr [ebp - 8], 4
cmp dword ptr [ebp + 8], edi
jb short loc_7889c1
loc_7889db:
cmp dword ptr [ebp + 8], edi
jb short loc_7889f2
push dword ptr [ebp + 010h]
mov ecx, ebx
push dword ptr [ebp + 0Ch]
push edx
call near ptr sub_788878
test eax, eax
jl short loc_788a03
loc_7889f2:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [esi + 014h]
jb near ptr loc_788951
loc_788a01:
xor eax, eax
loc_788a03:
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
