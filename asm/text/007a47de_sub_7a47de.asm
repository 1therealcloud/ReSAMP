.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_785538:near
public sub_7a47de
public loc_7a47f7
public loc_7a4809
public loc_7a48b0
public loc_7a48c6
public loc_7a48cf
public loc_7a48f9
public loc_7a4909
public loc_7a490f
public loc_7a492c
public loc_7a4943
public loc_7a4946
public loc_7a4968
public loc_7a498d
public loc_7a4991
public loc_7a4993
public loc_7a49a6
public loc_7a49be
public loc_7a49ca
public loc_7a49cc
public loc_7a49ed
public loc_7a49ef
public loc_7a49f0
public loc_7a49f6
.text segment byte public use32 'CODE'
sub_7a47de:
push ebp
mov ebp, esp
sub esp, 07Ch
push esi
mov esi, dword ptr [ebp + 8]
test esi, esi
push edi
mov edi, ecx
jne short loc_7a47f7
xor eax, eax
inc eax
jmp near ptr loc_7a49f0
loc_7a47f7:
mov ecx, esi
call near ptr sub_785538
test eax, eax
je short loc_7a4809
xor eax, eax
jmp near ptr loc_7a49f0
loc_7a4809:
mov esi, dword ptr [esi]
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 4]
xor edx, edx
push ebx
mov ebx, 0FFFFFFh
and esi, ebx
div esi
xor edx, edx
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 4]
and ecx, ebx
div ecx
mov edx, dword ptr [edi + 058h]
xor ebx, ebx
shl edx, 2
mov dword ptr [ebp + edx*1 - 05Ch], ebx
mov dword ptr [ebp - 030h], edx
mov edx, dword ptr [edi + 060h]
shl edx, 2
mov dword ptr [ebp + edx*1 - 05Ch], ebx
mov dword ptr [ebp - 02Ch], edx
mov edx, dword ptr [edi + 054h]
shl edx, 2
mov dword ptr [ebp + edx*1 - 05Ch], ebx
mov dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 01Ch], ebx
mov ebx, dword ptr [ebp - 030h]
mov dword ptr [ebp + ebx*1 - 07Ch], 2
mov ebx, dword ptr [ebp - 02Ch]
mov dword ptr [ebp + ebx*1 - 07Ch], 5
mov dword ptr [ebp + edx*1 - 07Ch], 3
mov edx, dword ptr [ebp - 010h]
xor ebx, ebx
mov dword ptr [ebp - 4], ebx
add eax, edx
cmp eax, ebx
mov dword ptr [ebp - 03Ch], eax
jbe near ptr loc_7a49ed
mov eax, esi
shl eax, 2
mov dword ptr [ebp - 02Ch], eax
mov eax, ecx
imul ecx, edx
shl eax, 2
neg ecx
shl ecx, 2
mov dword ptr [ebp - 024h], eax
mov eax, ecx
mov dword ptr [ebp - 030h], ebx
mov dword ptr [ebp - 034h], ecx
mov dword ptr [ebp - 028h], eax
loc_7a48b0:
mov ecx, dword ptr [ebp - 010h]
cmp dword ptr [ebp - 4], ecx
mov edx, dword ptr [edi + 014h]
jae short loc_7a48c6
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [ebx + eax*1]
jmp short loc_7a48cf
loc_7a48c6:
mov ecx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [eax + ecx*1]
loc_7a48cf:
mov esi, dword ptr [edx + eax*4]
mov eax, dword ptr [esi]
mov ecx, dword ptr [edi + 010h]
and dword ptr [ebp - 0Ch], 0
mov ebx, eax
shl ebx, 2
cmp dword ptr [ebp - 4], 0
mov ecx, dword ptr [ecx + ebx*1]
mov dword ptr [ebp - 020h], ebx
mov dword ptr [ebp - 038h], ecx
jbe short loc_7a4946
mov ecx, dword ptr [ebp - 034h]
and dword ptr [ebp - 018h], 0
mov dword ptr [ebp - 014h], ecx
loc_7a48f9:
mov ecx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [ebp - 010h]
jae short loc_7a4909
mov ecx, dword ptr [ebp + 8]
mov ebx, dword ptr [ebp - 018h]
jmp short loc_7a490f
loc_7a4909:
mov ecx, dword ptr [ebp + 0Ch]
mov ebx, dword ptr [ebp - 014h]
loc_7a490f:
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [ebx + ecx*1]
mov ecx, dword ptr [edx + ecx*4]
cmp eax, dword ptr [ecx]
jne short loc_7a492c
mov ebx, dword ptr [esi + 4]
cmp ebx, dword ptr [ecx + 4]
jne short loc_7a492c
mov ebx, dword ptr [esi + 8]
cmp ebx, dword ptr [ecx + 8]
je short loc_7a4943
loc_7a492c:
mov ecx, dword ptr [ebp - 024h]
add dword ptr [ebp - 014h], ecx
mov ecx, dword ptr [ebp - 02Ch]
inc dword ptr [ebp - 0Ch]
add dword ptr [ebp - 018h], ecx
mov ecx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [ebp - 4]
jb short loc_7a48f9
loc_7a4943:
mov ebx, dword ptr [ebp - 020h]
loc_7a4946:
mov ecx, dword ptr [ebp - 4]
cmp dword ptr [ebp - 0Ch], ecx
jne short loc_7a49cc
mov edx, dword ptr [edi + 060h]
cmp eax, edx
jne short loc_7a4968
cmp dword ptr [esi + 8], 1
jbe short loc_7a4968
inc dword ptr [ebp - 8]
cmp dword ptr [ebp - 8], 3
ja near ptr loc_7a49f6
loc_7a4968:
mov ecx, dword ptr [edi + 058h]
cmp eax, ecx
jne short loc_7a49a6
cmp byte ptr [esi + 050h], 3
jne short loc_7a4991
mov eax, dword ptr [edi + 030h]
and eax, 0FFFFh
cmp eax, 0101h
jne short loc_7a498d
inc dword ptr [ebp - 8]
cmp dword ptr [ebp - 8], 3
ja short loc_7a49f6
loc_7a498d:
mov eax, edx
jmp short loc_7a4993
loc_7a4991:
mov eax, ecx
loc_7a4993:
mov ecx, eax
shl ecx, 2
lea edx, [ebp + ecx*1 - 05Ch]
inc dword ptr [edx]
mov edx, dword ptr [edx]
cmp edx, dword ptr [ebp + ecx*1 - 07Ch]
jmp short loc_7a49ca
loc_7a49a6:
mov eax, dword ptr [ebp - 038h]
mov eax, dword ptr [eax + 4]
test al, 040h
jne short loc_7a49ed
test ah, 1
je short loc_7a49be
inc dword ptr [ebp - 01Ch]
cmp dword ptr [ebp - 01Ch], 3
jmp short loc_7a49ca
loc_7a49be:
lea ecx, [ebp + ebx*1 - 05Ch]
inc dword ptr [ecx]
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [ebp + ebx*1 - 07Ch]
loc_7a49ca:
ja short loc_7a49f6
loc_7a49cc:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 028h]
mov ebx, dword ptr [ebp - 030h]
add eax, dword ptr [ebp - 024h]
add ebx, dword ptr [ebp - 02Ch]
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [ebp - 03Ch]
mov dword ptr [ebp - 028h], eax
mov dword ptr [ebp - 030h], ebx
jb near ptr loc_7a48b0
loc_7a49ed:
xor eax, eax
loc_7a49ef:
pop ebx
loc_7a49f0:
pop edi
pop esi
leave
ret 8
loc_7a49f6:
xor eax, eax
inc eax
jmp short loc_7a49ef
.text ends
end
