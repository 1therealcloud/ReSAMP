.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FreeLibrary@4:byte
extern __imp__LocalFree@4:byte
extern sub_820ce6:near
extern sub_8266f0:near
extern unk_c9abe0:byte
public sub_8210cd
public loc_8210ec
public loc_8210f9
public loc_82110b
public loc_821124
public loc_82112a
public loc_821153
public loc_82115c
public loc_82118b
public loc_82118d
.text segment byte public use32 'CODE'
sub_8210cd:
push ebp
mov ebp, esp
push ecx
push ecx
and dword ptr [ebp - 4], 0
push ebx
mov ebx, dword ptr ds:[unk_c9abe0]
test ebx, ebx
je near ptr loc_82118d
push esi
mov edx, 0400000h
push edi
loc_8210ec:
mov eax, dword ptr [ebx + 4]
mov edi, dword ptr [eax + 4]
add edi, edx
mov ecx, edi
lea esi, [ecx + 1]
loc_8210f9:
mov al, byte ptr [ecx]
inc ecx
test al, al
jne short loc_8210f9
sub ecx, esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 8], ecx
lea eax, [esi + 1]
loc_82110b:
mov cl, byte ptr [esi]
inc esi
test cl, cl
jne short loc_82110b
mov ecx, dword ptr [ebp - 8]
sub esi, eax
cmp ecx, esi
jne short loc_821124
mov esi, dword ptr [ebp + 8]
xor eax, eax
repe cmpsb
je short loc_82112a
loc_821124:
mov ebx, dword ptr [ebx]
test ebx, ebx
jne short loc_8210ec
loc_82112a:
test ebx, ebx
je short loc_82118b
mov ecx, dword ptr [ebx + 4]
cmp dword ptr [ecx + 018h], 0
je short loc_82118b
mov esi, dword ptr [ecx + 8]
mov edi, dword ptr [ecx + 018h]
add esi, edx
mov eax, dword ptr [esi]
mov dword ptr [ebp + 8], eax
mov eax, dword ptr [ecx + 0Ch]
add eax, edx
add edi, edx
xor ecx, ecx
cmp dword ptr [eax], ecx
mov edx, eax
je short loc_82115c
loc_821153:
add edx, 4
inc ecx
cmp dword ptr [edx], 0
jne short loc_821153
loc_82115c:
shl ecx, 2
push ecx
push edi
push eax
call near ptr sub_8266f0
add esp, 0Ch
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__FreeLibrary@4]
and dword ptr [esi], 0
mov ecx, ebx
call near ptr sub_820ce6
push ebx
call dword ptr ds:[__imp__LocalFree@4]
mov dword ptr [ebp - 4], 1
loc_82118b:
pop edi
pop esi
loc_82118d:
mov eax, dword ptr [ebp - 4]
pop ebx
leave
ret 4
.text ends
end
