.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetModuleFileNameA@12:byte
extern __imp__GetModuleHandleA@4:byte
extern __imp__GetSystemDirectoryA@8:byte
extern __imp__RegCloseKey@4:byte
extern __imp__RegOpenKeyExA@20:byte
extern __imp__RegQueryValueExA@24:byte
extern aDonotloadfrombuildre:byte
extern aQtmlBuildresultsDebu:byte
extern aQuicktime_qts:byte
extern aQuicktime_qtsF:byte
extern aSoftwareAppleC:byte
extern aSourcesdrive:byte
extern strncpy:near
extern sub_8240c7:near
extern sub_8266a1:near
extern unk_8e2a8c:byte
public sub_81dfc0
public loc_81dfef
public loc_81e055
public loc_81e09f
public loc_81e0b6
public loc_81e129
public loc_81e17b
public loc_81e1f3
public loc_81e284
public loc_81e28f
public loc_81e2a6
public loc_81e303
public loc_81e310
public loc_81e317
public loc_81e36b
public loc_81e38c
public loc_81e390
public loc_81e396
public loc_81e3e6
public loc_81e3f2
.text segment byte public use32 'CODE'
sub_81dfc0:
sub esp, 0110h
push ebx
push ebp
mov ebp, dword ptr [esp + 011Ch]
xor ebx, ebx
xor eax, eax
cmp ebp, ebx
mov dword ptr [esp + 8], ebx
je near ptr loc_81e3f2
mov byte ptr [ebp], al
mov eax, dword ptr [esp + 0124h]
cmp eax, ebx
je short loc_81dfef
mov dword ptr [eax], ebx
loc_81dfef:
push esi
push edi
push offset aQuicktime_qts
call dword ptr ds:[__imp__GetModuleHandleA@4]
mov esi, dword ptr ds:[__imp__GetModuleFileNameA@12]
cmp eax, ebx
je short loc_81e055
lea ecx, [esp + 01Ch]
push 0104h
push ecx
push eax
call esi
test eax, eax
jbe short loc_81e055
lea edi, [esp + 01Ch]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
mov eax, dword ptr [esp + 0128h]
not ecx
add ecx, -0Eh
mov dword ptr [esp + 014h], ecx
lea edx, [ecx + 1]
cmp eax, edx
jbe short loc_81e055
lea eax, [esp + 01Ch]
push ecx
push eax
push ebp
call near ptr strncpy
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
mov byte ptr [ecx + ebp*1], 0
jmp near ptr loc_81e390
loc_81e055:
lea edx, [esp + 01Ch]
push 0F6h
push edx
push ebx
mov dword ptr [esp + 024h], ebx
call esi
test eax, eax
jbe near ptr loc_81e129
lea edi, [esp + 01Ch]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
mov eax, dword ptr [esp + 0128h]
not ecx
dec ecx
cmp eax, ecx
mov dword ptr [esp + 014h], ecx
jbe near ptr loc_81e129
lea eax, [esp + ecx*1 + 01Bh]
lea ecx, [esp + 01Ch]
cmp eax, ecx
jb near ptr loc_81e129
loc_81e09f:
mov cl, byte ptr [eax]
cmp cl, 05Ch
je short loc_81e0b6
cmp cl, 02Fh
je short loc_81e0b6
dec eax
lea edx, [esp + 01Ch]
cmp eax, edx
jae short loc_81e09f
jmp short loc_81e129
loc_81e0b6:
lea ecx, [esp + 01Ch]
cmp eax, ecx
jb short loc_81e129
mov byte ptr [eax + 1], 0
lea edi, [esp + 01Ch]
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
sub edi, ecx
push ebx
mov edx, ecx
mov esi, edi
mov edi, ebp
shr ecx, 2
rep movsd
mov ecx, edx
lea edx, [esp + 020h]
and ecx, 3
rep movsb
mov edi, offset aQuicktime_qts
or ecx, 0FFFFFFFFh
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov edi, edx
mov edx, ecx
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, edx
dec edi
shr ecx, 2
rep movsd
mov ecx, edx
lea eax, [esp + 020h]
and ecx, 3
push eax
rep movsb
call near ptr sub_8266a1
add esp, 8
test eax, eax
je near ptr loc_81e390
mov byte ptr [ebp], 0
loc_81e129:
lea ecx, [esp + 010h]
push ecx
push 020019h
push ebx
mov ebx, dword ptr ds:[__imp__RegOpenKeyExA@20]
push offset aSoftwareAppleC
push 080000002h
call ebx
test eax, eax
jne short loc_81e17b
mov ecx, dword ptr [esp + 010h]
lea edx, [esp + 014h]
lea eax, [esp + 018h]
push edx
push eax
push 0
push 0
push offset aDonotloadfrombuildre
push ecx
mov dword ptr [esp + 02Ch], 4
call dword ptr ds:[__imp__RegQueryValueExA@24]
mov edx, dword ptr [esp + 010h]
push edx
call dword ptr ds:[__imp__RegCloseKey@4]
loc_81e17b:
mov eax, dword ptr [esp + 018h]
test eax, eax
jne near ptr loc_81e2a6
push offset aSourcesdrive
call near ptr sub_8240c7
add esp, 4
test eax, eax
je short loc_81e1f3
mov edi, eax
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
sub edi, ecx
mov eax, ecx
mov esi, edi
mov edi, ebp
shr ecx, 2
rep movsd
mov ecx, eax
xor eax, eax
and ecx, 3
push eax
rep movsb
mov edi, offset aQtmlBuildresultsDebu
or ecx, 0FFFFFFFFh
repne scasb
not ecx
sub edi, ecx
push ebp
mov esi, edi
mov edx, ecx
mov edi, ebp
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, edx
dec edi
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
call near ptr sub_8266a1
add esp, 8
test eax, eax
je short loc_81e1f3
mov byte ptr [ebp], 0
loc_81e1f3:
cmp byte ptr [ebp], 0
jne near ptr loc_81e28f
lea eax, [esp + 010h]
push eax
push 020019h
push 0
push offset aSoftwareAppleC
push 080000002h
call ebx
test eax, eax
jne short loc_81e28f
mov ecx, dword ptr [esp + 0128h]
lea edx, [esp + 014h]
push edx
push ebp
push eax
push eax
mov eax, dword ptr [esp + 020h]
push offset aSourcesdrive
push eax
mov dword ptr [esp + 02Ch], ecx
call dword ptr ds:[__imp__RegQueryValueExA@24]
test eax, eax
jne short loc_81e284
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_81e284
mov edi, offset aQtmlBuildresultsDebu
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
sub edi, ecx
push eax
mov esi, edi
mov edx, ecx
mov edi, ebp
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, edx
dec edi
shr ecx, 2
rep movsd
mov ecx, edx
push ebp
and ecx, 3
rep movsb
call near ptr sub_8266a1
add esp, 8
test eax, eax
je short loc_81e284
mov byte ptr [ebp], 0
loc_81e284:
mov eax, dword ptr [esp + 010h]
push eax
call dword ptr ds:[__imp__RegCloseKey@4]
loc_81e28f:
mov eax, dword ptr [esp + 012Ch]
test eax, eax
je short loc_81e2a6
mov dl, byte ptr [ebp]
xor ecx, ecx
test dl, dl
setne cl
mov dword ptr [eax], ecx
loc_81e2a6:
cmp byte ptr [ebp], 0
jne short loc_81e310
lea edx, [esp + 010h]
push edx
push 020019h
push 0
push offset aSoftwareAppleC
push 080000002h
call ebx
test eax, eax
jne short loc_81e310
mov ecx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 0128h]
lea eax, [esp + 014h]
mov dword ptr [esp + 014h], esi
push eax
push ebp
push 0
push 0
push offset aQuicktime_qtsF
push ecx
call dword ptr ds:[__imp__RegQueryValueExA@24]
test eax, eax
jne short loc_81e303
push eax
push ebp
call near ptr sub_8266a1
add esp, 8
test eax, eax
je short loc_81e303
mov byte ptr [ebp], 0
loc_81e303:
mov edx, dword ptr [esp + 010h]
push edx
call dword ptr ds:[__imp__RegCloseKey@4]
jmp short loc_81e317
loc_81e310:
mov esi, dword ptr [esp + 0128h]
loc_81e317:
cmp byte ptr [ebp], 0
jne short loc_81e396
lea eax, [esp + 010h]
push eax
push 020019h
push 0
push offset aSoftwareAppleC
push 080000001h
call ebx
test eax, eax
jne short loc_81e36b
mov edx, dword ptr [esp + 010h]
lea ecx, [esp + 014h]
push ecx
push ebp
push eax
push eax
push offset aQuicktime_qtsF
push edx
mov dword ptr [esp + 02Ch], esi
call dword ptr ds:[__imp__RegQueryValueExA@24]
test eax, eax
jne short loc_81e36b
push eax
push ebp
call near ptr sub_8266a1
add esp, 8
test eax, eax
je short loc_81e36b
mov byte ptr [ebp], 0
loc_81e36b:
cmp byte ptr [ebp], 0
jne short loc_81e396
push esi
push ebp
call dword ptr ds:[__imp__GetSystemDirectoryA@8]
test eax, eax
jbe short loc_81e38c
push 0
push ebp
call near ptr sub_8266a1
add esp, 8
test eax, eax
je short loc_81e390
loc_81e38c:
mov byte ptr [ebp], 0
loc_81e390:
cmp byte ptr [ebp], 0
je short loc_81e3e6
loc_81e396:
mov edi, ebp
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
cmp byte ptr [ecx + ebp*1 - 1], 05Ch
je short loc_81e3e6
mov edi, ebp
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
dec ecx
cmp byte ptr [ecx + ebp*1 - 1], 02Fh
je short loc_81e3e6
mov edi, offset unk_8e2a8c
or ecx, 0FFFFFFFFh
xor eax, eax
repne scasb
not ecx
sub edi, ecx
mov esi, edi
mov edx, ecx
mov edi, ebp
or ecx, 0FFFFFFFFh
repne scasb
mov ecx, edx
dec edi
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
loc_81e3e6:
mov cl, byte ptr [ebp]
xor eax, eax
test cl, cl
pop edi
pop esi
setne al
loc_81e3f2:
pop ebp
pop ebx
add esp, 0110h
ret
db 090h,090h,090h,090h,090h
.text ends
end
