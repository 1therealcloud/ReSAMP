.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___sbh_heap_init:near
extern unk_c9c2e4:byte
extern unk_c9c2f8:byte
public __set_sbh_threshold
public loc_82d185
public loc_82d188
public loc_82d1be
.text segment byte public use32 'CODE'
__set_sbh_threshold:
mov eax, dword ptr ds:[unk_c9c2f8]
cmp eax, 3
jne short loc_82d188
mov eax, dword ptr [esp + 4]
cmp eax, 03F8h
ja short loc_82d185
mov dword ptr ds:[unk_c9c2e4], eax
xor eax, eax
inc eax
ret
loc_82d185:
xor eax, eax
ret
loc_82d188:
cmp eax, 1
push esi
jne short loc_82d1be
mov esi, dword ptr [esp + 8]
test esi, esi
jbe short loc_82d1be
cmp esi, 03F8h
ja short loc_82d1be
push esi
call near ptr ___sbh_heap_init
test eax, eax
pop ecx
je short loc_82d1be
xor eax, eax
mov dword ptr ds:[unk_c9c2e4], esi
mov dword ptr ds:[unk_c9c2f8], 3
inc eax
pop esi
ret
loc_82d1be:
xor eax, eax
pop esi
ret
.text ends
end
