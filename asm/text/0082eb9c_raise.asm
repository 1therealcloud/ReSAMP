.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __exit:near
extern __getptd:near
extern __lock:near
extern __try:near
extern _siglookup:near
extern loc_82ed0d:near
extern loc_82ed0f:near
extern sub_82ecd7:near
extern unk_88c2a0:byte
extern unk_8e3588:byte
extern unk_8e358c:byte
extern unk_c9aee4:byte
extern unk_c9aee8:byte
extern unk_c9aeec:byte
extern unk_c9aef0:byte
public _raise
public loc_82ebd7
public loc_82ebe4
public loc_82ebf1
public loc_82ebfe
public loc_82ec1e
public loc_82ec29
public loc_82ec33
public loc_82ec4a
public loc_82ec58
public loc_82ec6d
public loc_82ec88
public loc_82ec92
public loc_82ecb4
public loc_82ecb6
.text segment byte public use32 'CODE'
_raise:
push 020h
push offset unk_88c2a0
call near ptr __try
xor ecx, ecx
mov dword ptr [ebp - 01Ch], ecx
mov eax, dword ptr [ebp + 8]
dec eax
dec eax
je short loc_82ec1e
dec eax
dec eax
je short loc_82ebfe
sub eax, 4
je short loc_82ebfe
sub eax, 3
je short loc_82ebfe
sub eax, 4
je short loc_82ebf1
sub eax, 6
je short loc_82ebe4
dec eax
je short loc_82ebd7
or eax, 0FFFFFFFFh
jmp near ptr loc_82ed0f
loc_82ebd7:
mov esi, offset unk_c9aeec
mov edi, dword ptr ds:[unk_c9aeec]
jmp short loc_82ec29
loc_82ebe4:
mov esi, offset unk_c9aee8
mov edi, dword ptr ds:[unk_c9aee8]
jmp short loc_82ec29
loc_82ebf1:
mov esi, offset unk_c9aef0
mov edi, dword ptr ds:[unk_c9aef0]
jmp short loc_82ec29
loc_82ebfe:
call near ptr __getptd
mov ebx, eax
mov dword ptr [ebp - 024h], ebx
mov edx, dword ptr [ebx + 054h]
mov esi, dword ptr [ebp + 8]
call near ptr _siglookup
mov esi, eax
add esi, 8
mov edi, dword ptr [esi]
xor ecx, ecx
jmp short loc_82ec33
loc_82ec1e:
mov esi, offset unk_c9aee4
mov edi, dword ptr ds:[unk_c9aee4]
loc_82ec29:
mov dword ptr [ebp - 01Ch], 1
mov ebx, dword ptr [ebp - 024h]
loc_82ec33:
mov dword ptr [ebp - 020h], edi
cmp edi, 1
je near ptr loc_82ed0d
cmp edi, ecx
jne short loc_82ec4a
push 3
call near ptr __exit
loc_82ec4a:
cmp dword ptr [ebp - 01Ch], ecx
je short loc_82ec58
push ecx
call near ptr __lock
pop ecx
xor ecx, ecx
loc_82ec58:
mov dword ptr [ebp - 4], ecx
mov eax, dword ptr [ebp + 8]
cmp eax, 8
je short loc_82ec6d
cmp eax, 0Bh
je short loc_82ec6d
cmp eax, 4
jne short loc_82ec88
loc_82ec6d:
mov edx, dword ptr [ebx + 058h]
mov dword ptr [ebp - 028h], edx
mov dword ptr [ebx + 058h], ecx
cmp eax, 8
jne short loc_82ecb4
mov edx, dword ptr [ebx + 05Ch]
mov dword ptr [ebp - 02Ch], edx
mov dword ptr [ebx + 05Ch], 08Ch
loc_82ec88:
cmp eax, 8
jne short loc_82ecb4
mov eax, dword ptr ds:[unk_8e3588]
loc_82ec92:
mov dword ptr [ebp - 030h], eax
mov edx, dword ptr ds:[unk_8e358c]
mov esi, dword ptr ds:[unk_8e3588]
add edx, esi
cmp eax, edx
jge short loc_82ecb6
lea edx, [eax + eax*2]
mov esi, dword ptr [ebx + 054h]
mov dword ptr [esi + edx*4 + 8], ecx
inc eax
jmp short loc_82ec92
loc_82ecb4:
mov dword ptr [esi], ecx
loc_82ecb6:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82ecd7
cmp dword ptr [ebp + 8], 8
db 075h,01Fh ; jne 0x82ece4
push dword ptr [ebx + 05Ch]
push 8
call edi
pop ecx
db 0EBh,01Ah ; jmp 0x82ece9
.text ends
end
