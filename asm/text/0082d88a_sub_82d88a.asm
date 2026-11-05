.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___initmbctable:near
extern __ismbblead:near
extern gta_empty_string:byte
extern unk_c9c414:byte
extern unk_c9d430:byte
public sub_82d88a
public loc_82d898
public loc_82d8aa
public loc_82d8b7
public loc_82d8ca
public loc_82d8d1
public loc_82d8d8
public loc_82d8dc
public loc_82d8e4
public loc_82d8e8
public loc_82d8e9
public loc_82d8ef
.text segment byte public use32 'CODE'
sub_82d88a:
cmp dword ptr ds:[unk_c9d430], 0
jne short loc_82d898
call near ptr ___initmbctable
loc_82d898:
push esi
mov esi, dword ptr ds:[unk_c9c414]
test esi, esi
jne short loc_82d8aa
mov esi, offset gta_empty_string
jmp short loc_82d8ef
loc_82d8aa:
mov al, byte ptr [esi]
cmp al, 022h
jne short loc_82d8d8
inc esi
mov al, byte ptr [esi]
cmp al, 022h
je short loc_82d8e8
loc_82d8b7:
test al, al
je short loc_82d8d1
movzx eax, al
push eax
call near ptr __ismbblead
test eax, eax
pop ecx
je short loc_82d8ca
inc esi
loc_82d8ca:
inc esi
mov al, byte ptr [esi]
cmp al, 022h
jne short loc_82d8b7
loc_82d8d1:
cmp byte ptr [esi], 022h
jne short loc_82d8e9
jmp short loc_82d8e8
loc_82d8d8:
cmp al, 020h
jbe short loc_82d8e9
loc_82d8dc:
inc esi
cmp byte ptr [esi], 020h
ja short loc_82d8dc
jmp short loc_82d8e9
loc_82d8e4:
cmp al, 020h
ja short loc_82d8ef
loc_82d8e8:
inc esi
loc_82d8e9:
mov al, byte ptr [esi]
test al, al
jne short loc_82d8e4
loc_82d8ef:
mov eax, esi
pop esi
ret
.text ends
end
