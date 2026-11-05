.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __imp__GetACP@0:byte
extern __imp__GetOEMCP@0:byte
extern __lock:near
extern __try:near
extern __unlockexit_0:near
extern _free:near
extern _malloc:near
extern sub_83319e:near
extern unk_88db80:byte
extern unk_c9af40:byte
extern unk_c9af8c:byte
extern unk_c9c080:byte
extern unk_c9c084:byte
extern unk_c9c088:byte
extern unk_c9c0a0:byte
extern unk_c9c1a4:byte
extern unk_c9c1b0:byte
extern unk_c9c1c0:byte
public sub_833344
public loc_833381
public loc_833398
public loc_8333ac
public loc_8333cc
public loc_8333dc
public loc_83340c
public loc_833424
public loc_833426
public loc_83343d
public loc_83343f
public loc_833459
public loc_83345f
public loc_833476
public loc_833479
.text segment byte public use32 'CODE'
sub_833344:
push 014h
push offset unk_88db80
call near ptr __try
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
push 0Dh
call near ptr __lock
pop ecx
xor edi, edi
mov dword ptr [ebp - 4], edi
mov dword ptr ds:[unk_c9af8c], edi
mov eax, dword ptr [ebp + 8]
cmp eax, -2
jne short loc_833381
mov dword ptr ds:[unk_c9af8c], 1
call dword ptr ds:[__imp__GetOEMCP@0]
jmp short loc_8333ac
loc_833381:
cmp eax, -3
jne short loc_833398
mov dword ptr ds:[unk_c9af8c], 1
call dword ptr ds:[__imp__GetACP@0]
jmp short loc_8333ac
loc_833398:
cmp eax, -4
jne short loc_8333ac
mov dword ptr ds:[unk_c9af8c], 1
mov eax, dword ptr ds:[unk_c9af40]
loc_8333ac:
mov dword ptr [ebp + 8], eax
cmp eax, dword ptr ds:[unk_c9c1a4]
je near ptr loc_833476
mov esi, dword ptr ds:[unk_c9c084]
mov dword ptr [ebp - 020h], esi
cmp esi, edi
je short loc_8333cc
cmp dword ptr [esi], edi
je short loc_8333dc
loc_8333cc:
push 0220h
call near ptr _malloc
pop ecx
mov esi, eax
mov dword ptr [ebp - 020h], esi
loc_8333dc:
cmp esi, edi
je short loc_83345f
push dword ptr [ebp + 8]
call near ptr sub_83319e
pop ecx
mov dword ptr [ebp - 01Ch], eax
cmp eax, edi
jne short loc_83345f
mov dword ptr [esi], edi
mov eax, dword ptr ds:[unk_c9c1a4]
mov dword ptr [esi + 4], eax
mov eax, dword ptr ds:[unk_c9c088]
mov dword ptr [esi + 8], eax
mov eax, dword ptr ds:[unk_c9c080]
mov dword ptr [esi + 0Ch], eax
xor eax, eax
loc_83340c:
mov dword ptr [ebp - 024h], eax
cmp eax, 5
jge short loc_833424
mov cx, word ptr [eax*2 + unk_c9c1b0]
mov word ptr [esi + eax*2 + 010h], cx
inc eax
jmp short loc_83340c
loc_833424:
xor eax, eax
loc_833426:
mov dword ptr [ebp - 024h], eax
cmp eax, 0101h
jge short loc_83343d
mov cl, byte ptr [eax + unk_c9c0a0]
mov byte ptr [eax + esi*1 + 01Ch], cl
inc eax
jmp short loc_833426
loc_83343d:
xor eax, eax
loc_83343f:
mov dword ptr [ebp - 024h], eax
cmp eax, 0100h
jge short loc_833459
mov cl, byte ptr [eax + unk_c9c1c0]
mov byte ptr [eax + esi*1 + 011Dh], cl
inc eax
jmp short loc_83343f
loc_833459:
mov dword ptr ds:[unk_c9c084], esi
loc_83345f:
cmp dword ptr [ebp - 01Ch], -1
jne short loc_833479
cmp esi, dword ptr ds:[unk_c9c084]
je short loc_833479
push esi
call near ptr _free
pop ecx
jmp short loc_833479
loc_833476:
mov dword ptr [ebp - 01Ch], edi
loc_833479:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr __unlockexit_0
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
