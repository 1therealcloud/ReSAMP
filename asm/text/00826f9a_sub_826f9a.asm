.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?FrameUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z:near
extern __SEH_epilog:near
extern __getptd:near
extern __try:near
extern sub_82704d:near
extern sub_827adf:near
extern unk_8882e0:byte
extern unknown_libname_41:near
public sub_826f9a
public loc_826fc2
public loc_826fd1
public loc_826fd6
public loc_827007
public loc_827026
public loc_82702b
public loc_82703e
.text segment byte public use32 'CODE'
sub_826f9a:
push 010h
push offset unk_8882e0
call near ptr __try
mov ebx, dword ptr [ebp + 8]
mov esi, dword ptr [ebx + 8]
mov dword ptr [ebp - 01Ch], esi
call near ptr __getptd
add eax, 080h
inc dword ptr [eax]
and dword ptr [ebp - 4], 0
mov edi, dword ptr [ebp + 010h]
loc_826fc2:
cmp esi, dword ptr [ebp + 014h]
je short loc_82702b
cmp esi, -1
jle short loc_826fd1
cmp esi, dword ptr [edi + 4]
jl short loc_826fd6
loc_826fd1:
call near ptr sub_827adf
loc_826fd6:
mov eax, esi
shl eax, 3
mov ecx, dword ptr [edi + 8]
add ecx, eax
mov esi, dword ptr [ecx]
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 4], 1
cmp dword ptr [ecx + 4], 0
je short loc_827007
mov dword ptr [ebx + 8], esi
push 0103h
push ebx
mov ecx, dword ptr [edi + 8]
push dword ptr [ecx + eax*1 + 4]
call near ptr unknown_libname_41
loc_827007:
and dword ptr [ebp - 4], 0
jmp short loc_827026
mov eax, dword ptr [ebp - 014h]
call near ptr ?FrameUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z
ret
mov esp, dword ptr [ebp - 018h]
and dword ptr [ebp - 4], 0
mov edi, dword ptr [ebp + 010h]
mov ebx, dword ptr [ebp + 8]
mov esi, dword ptr [ebp - 020h]
loc_827026:
mov dword ptr [ebp - 01Ch], esi
jmp short loc_826fc2
loc_82702b:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82704d
cmp esi, dword ptr [ebp + 014h]
je short loc_82703e
call near ptr sub_827adf
loc_82703e:
mov dword ptr [ebx + 8], esi
call near ptr __SEH_epilog
ret
mov ebx, dword ptr [ebp + 8]
mov esi, dword ptr [ebp - 01Ch]
.text ends
end
