.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __free_lc_time:near
extern __get_lc_time:near
extern _calloc:near
extern _free:near
extern unk_8e36c0:byte
extern unk_8e36c8:byte
extern unk_c9aefc:byte
extern unk_c9af3c:byte
public ___init_time
public loc_82fd95
public loc_82fd9a
public loc_82fdb3
public loc_82fdc1
public loc_82fdd2
.text segment byte public use32 'CODE'
___init_time:
cmp dword ptr ds:[unk_c9af3c], 0
push esi
je short loc_82fdc1
push 0B8h
push 1
call near ptr _calloc
mov esi, eax
test esi, esi
pop ecx
pop ecx
jne short loc_82fd9a
loc_82fd95:
xor eax, eax
inc eax
pop esi
ret
loc_82fd9a:
call near ptr __get_lc_time
test eax, eax
je short loc_82fdb3
push esi
call near ptr __free_lc_time
push esi
call near ptr _free
pop ecx
pop ecx
jmp short loc_82fd95
loc_82fdb3:
mov dword ptr ds:[unk_8e36c0], esi
mov dword ptr ds:[unk_c9aefc], esi
jmp short loc_82fdd2
loc_82fdc1:
and dword ptr ds:[unk_c9aefc], 0
mov dword ptr ds:[unk_8e36c0], offset unk_8e36c8
loc_82fdd2:
xor eax, eax
pop esi
ret
.text ends
end
