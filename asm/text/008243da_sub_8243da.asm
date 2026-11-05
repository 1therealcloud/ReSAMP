.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __callnewh:near
extern __imp__HeapReAlloc@16:byte
extern hHeap:byte
extern unk_c9adcc:byte
public sub_8243da
public loc_8243e8
public loc_8243f7
public loc_82440e
public loc_824410
.text segment byte public use32 'CODE'
sub_8243da:
xor eax, eax
cmp esi, -020h
ja short loc_8243f7
cmp esi, ebx
jne short loc_8243e8
xor esi, esi
inc esi
loc_8243e8:
push esi
push edi
push ebx
push dword ptr ds:[hHeap]
call dword ptr ds:[__imp__HeapReAlloc@16]
loc_8243f7:
cmp eax, ebx
jne short loc_824410
cmp dword ptr ds:[unk_c9adcc], ebx
je short loc_824410
push esi
call near ptr __callnewh
pop ecx
test eax, eax
jne short sub_8243da
loc_82440e:
xor eax, eax
loc_824410:
call near ptr __SEH_epilog
ret
.text ends
end
