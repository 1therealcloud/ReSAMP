.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __lock:near
extern __try:near
extern sub_82e995:near
extern unk_88c280:byte
extern unk_c9aee4:byte
extern unk_c9aee8:byte
public _ctrlevent_capture@4
public loc_82e95a
public loc_82e971
public loc_82e97f
.text segment byte public use32 'CODE'
_ctrlevent_capture@4:
push 014h
push offset unk_88c280
call near ptr __try
xor edi, edi
push edi
call near ptr __lock
pop ecx
mov dword ptr [ebp - 4], edi
cmp dword ptr [ebp + 8], edi
jne short loc_82e95a
mov dword ptr [ebp - 01Ch], offset unk_c9aee4
mov esi, dword ptr ds:[unk_c9aee4]
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 024h], 2
jmp short loc_82e971
loc_82e95a:
mov dword ptr [ebp - 01Ch], offset unk_c9aee8
mov esi, dword ptr ds:[unk_c9aee8]
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 024h], 015h
loc_82e971:
cmp esi, edi
je short loc_82e97f
cmp esi, 1
je short loc_82e97f
mov eax, dword ptr [ebp - 01Ch]
mov dword ptr [eax], edi
loc_82e97f:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82e995
cmp esi, edi
db 075h,011h ; jne 0x82e99d
xor eax, eax
db 0EBh,01Bh ; jmp 0x82e9ab
.text ends
end
