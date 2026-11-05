.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___wtomb_environ:near
extern __mbsnbicoll:near
extern _strlen:near
extern unk_c9ac28:byte
extern unk_c9ac30:byte
extern unk_c9d424:byte
public _getenv
public loc_82405a
public loc_82407b
public loc_82408e
public loc_8240b0
public loc_8240b3
public loc_8240b9
public loc_8240bb
public loc_8240bf
.text segment byte public use32 'CODE'
_getenv:
cmp dword ptr ds:[unk_c9d424], 0
push esi
mov esi, dword ptr ds:[unk_c9ac28]
jne short loc_82405a
xor eax, eax
pop esi
ret
loc_82405a:
test esi, esi
push ebx
push edi
jne short loc_82407b
cmp dword ptr ds:[unk_c9ac30], esi
je short loc_8240b9
call near ptr ___wtomb_environ
test eax, eax
jne short loc_8240b9
mov esi, dword ptr ds:[unk_c9ac28]
test esi, esi
je short loc_8240b9
loc_82407b:
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
je short loc_8240b9
push ebx
call near ptr _strlen
pop ecx
mov edi, eax
jmp short loc_8240b3
loc_82408e:
push eax
call near ptr _strlen
cmp eax, edi
pop ecx
jbe short loc_8240b0
mov eax, dword ptr [esi]
cmp byte ptr [eax + edi*1], 03Dh
jne short loc_8240b0
push edi
push ebx
push eax
call near ptr __mbsnbicoll
add esp, 0Ch
test eax, eax
je short loc_8240bf
loc_8240b0:
add esi, 4
loc_8240b3:
mov eax, dword ptr [esi]
test eax, eax
jne short loc_82408e
loc_8240b9:
xor eax, eax
loc_8240bb:
pop edi
pop ebx
pop esi
ret
loc_8240bf:
mov eax, dword ptr [esi]
lea eax, [eax + edi*1 + 1]
jmp short loc_8240bb
.text ends
end
