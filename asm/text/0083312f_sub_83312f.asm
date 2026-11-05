.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __getptd:near
extern __lock:near
extern __try:near
extern __unlockexit:near
extern _free:near
extern unk_88db70:byte
extern unk_c9c084:byte
public sub_83312f
public loc_83316e
public loc_833181
.text segment byte public use32 'CODE'
sub_83312f:
push 010h
push offset unk_88db70
call near ptr __try
push 0Dh
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], 0
call near ptr __getptd
mov edi, eax
mov dword ptr [ebp - 01Ch], edi
mov esi, dword ptr [edi + 060h]
mov dword ptr [ebp - 020h], esi
cmp esi, dword ptr ds:[unk_c9c084]
je short loc_833181
test esi, esi
je short loc_83316e
dec dword ptr [esi]
jne short loc_83316e
push esi
call near ptr _free
pop ecx
loc_83316e:
mov eax, dword ptr ds:[unk_c9c084]
mov dword ptr [edi + 060h], eax
mov esi, dword ptr ds:[unk_c9c084]
mov dword ptr [ebp - 020h], esi
inc dword ptr [esi]
loc_833181:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr __unlockexit
mov eax, esi
call near ptr __SEH_epilog
ret
mov esi, dword ptr [ebp - 020h]
.text ends
end
