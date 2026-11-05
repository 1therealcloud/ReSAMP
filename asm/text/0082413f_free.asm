.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___sbh_find_block:near
extern ___sbh_free_block:near
extern __lock:near
extern __try:near
extern sub_824192:near
extern unk_888038:byte
extern unk_c9c2f8:byte
public _free
public loc_82417e
.text segment byte public use32 'CODE'
_free:
push 0Ch
push offset unk_888038
call near ptr __try
mov esi, dword ptr [ebp + 8]
test esi, esi
db 074h,058h ; je 0x8241aa
cmp dword ptr ds:[unk_c9c2f8], 3
db 075h,040h ; jne 0x82419b
push 4
call near ptr __lock
pop ecx
and dword ptr [ebp - 4], 0
push esi
call near ptr ___sbh_find_block
pop ecx
mov dword ptr [ebp - 01Ch], eax
test eax, eax
je short loc_82417e
push esi
push eax
call near ptr ___sbh_free_block
pop ecx
pop ecx
loc_82417e:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_824192
cmp dword ptr [ebp - 01Ch], 0
db 075h,01Dh ; jne 0x8241aa
push dword ptr [ebp + 8]
db 0EBh,0Ah ; jmp 0x82419c
.text ends
end
