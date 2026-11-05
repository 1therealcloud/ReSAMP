.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e9430:near
extern unk_883720:byte
public sub_7e18d0
public loc_7e1900
public loc_7e1911
public loc_7e191b
public loc_7e192d
public loc_7e1935
public loc_7e193e
public loc_7e1942
public loc_7e1965
public loc_7e199a
public loc_7e19b0
.text segment byte public use32 'CODE'
sub_7e18d0:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
push edi
je near ptr loc_7e19b0
mov eax, dword ptr [esi + 01Ch]
test eax, eax
je near ptr loc_7e19b0
cmp dword ptr [eax], 0Dh
je short loc_7e1900
mov dword ptr [eax], 0Dh
mov eax, dword ptr [esi + 01Ch]
mov dword ptr [eax + 4], 0
loc_7e1900:
mov ebx, dword ptr [esi + 4]
test ebx, ebx
jne short loc_7e1911
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFBh
pop ebx
ret
loc_7e1911:
mov ebp, dword ptr [esi + 01Ch]
mov edi, dword ptr [esi]
mov ecx, edi
mov eax, dword ptr [ebp + 4]
loc_7e191b:
cmp eax, 4
jae short loc_7e1942
mov dl, byte ptr [ecx]
cmp dl, byte ptr [eax + unk_883720]
jne short loc_7e192d
inc eax
jmp short loc_7e193e
loc_7e192d:
test dl, dl
je short loc_7e1935
xor eax, eax
jmp short loc_7e193e
loc_7e1935:
mov edx, 4
sub edx, eax
mov eax, edx
loc_7e193e:
inc ecx
dec ebx
jne short loc_7e191b
loc_7e1942:
mov edx, ecx
mov dword ptr [esi], ecx
sub edx, edi
mov edi, dword ptr [esi + 8]
add edi, edx
mov dword ptr [esi + 4], ebx
mov dword ptr [esi + 8], edi
cmp eax, 4
mov dword ptr [ebp + 4], eax
je short loc_7e1965
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFDh
pop ebx
ret
loc_7e1965:
mov eax, dword ptr [esi + 01Ch]
mov edi, dword ptr [esi + 8]
mov ebp, dword ptr [esi + 014h]
xor ecx, ecx
cmp eax, ecx
je short loc_7e199a
mov dword ptr [esi + 014h], ecx
mov dword ptr [esi + 8], ecx
mov dword ptr [esi + 018h], ecx
mov edx, dword ptr [eax + 0Ch]
neg edx
sbb edx, edx
push ecx
and edx, 7
push esi
mov dword ptr [eax], edx
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [eax + 014h]
push ecx
call near ptr sub_7e9430
add esp, 0Ch
loc_7e199a:
mov edx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 8], edi
mov dword ptr [esi + 014h], ebp
pop edi
pop esi
pop ebp
mov dword ptr [edx], 7
xor eax, eax
pop ebx
ret
loc_7e19b0:
pop edi
pop esi
pop ebp
mov eax, 0FFFFFFFEh
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
