.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___freetlocinfo:near
extern __local_unwind2:near
extern __lock:near
extern __try:near
extern _free:near
extern _malloc:near
extern loc_825bcd:near
extern sub_82524d:near
extern sub_82589a:near
extern sub_825bc2:near
extern sub_825bcb:near
extern unk_888270:byte
extern unk_8e2ec0:byte
extern unk_8e2f14:byte
extern unk_8e36c0:byte
extern unk_8e3780:byte
extern unk_8e37bc:byte
extern unk_8e37c0:byte
extern unk_8e37d0:byte
extern unk_c9aefc:byte
extern unk_c9af00:byte
extern unk_c9af28:byte
extern unk_c9af40:byte
extern unk_c9af44:byte
extern unk_c9c2c0:byte
extern unk_c9c2c4:byte
extern unk_c9c2c8:byte
extern unk_c9c2cc:byte
extern unk_c9c2d0:byte
public _setlocale
public loc_825aca
public loc_825ae3
public loc_825b0c
public loc_825b22
public loc_825b99
public loc_825ba4
public loc_825bb4
.text segment byte public use32 'CODE'
_setlocale:
push 014h
push offset unk_888270
call near ptr __try
mov edi, dword ptr [ebp + 8]
xor ebx, ebx
cmp edi, ebx
jl near ptr sub_825bcb
cmp edi, 5
jg near ptr sub_825bcb
push 0Ch
call near ptr __lock
pop ecx
mov dword ptr [ebp - 4], ebx
cmp dword ptr [ebp + 0Ch], ebx
jne short loc_825aca
xor ecx, ecx
mov edx, edi
call near ptr sub_82589a
mov esi, eax
push -1
lea eax, [ebp - 010h]
push eax
call near ptr __local_unwind2
pop ecx
pop ecx
mov eax, esi
jmp near ptr loc_825bcd
loc_825aca:
push 054h
call near ptr _malloc
pop ecx
mov esi, eax
mov dword ptr [ebp - 01Ch], esi
cmp esi, ebx
jne short loc_825ae3
mov dword ptr [ebp - 020h], ebx
jmp near ptr loc_825ba4
loc_825ae3:
mov ecx, dword ptr [ebp + 0Ch]
mov edx, edi
call near ptr sub_82589a
mov dword ptr [ebp - 020h], eax
cmp eax, ebx
je near ptr loc_825ba4
mov dword ptr [esi], ebx
mov eax, dword ptr ds:[unk_c9af40]
mov dword ptr [esi + 4], eax
mov eax, dword ptr ds:[unk_c9af44]
mov dword ptr [esi + 8], eax
xor eax, eax
loc_825b0c:
mov dword ptr [ebp - 024h], eax
cmp eax, 5
jg short loc_825b22
mov ecx, dword ptr [eax*4 + unk_c9af28]
mov dword ptr [esi + eax*4 + 0Ch], ecx
inc eax
jmp short loc_825b0c
loc_825b22:
mov eax, dword ptr ds:[unk_8e37c0]
mov dword ptr [esi + 024h], eax
mov eax, dword ptr ds:[unk_8e37d0]
mov dword ptr [esi + 028h], eax
mov eax, dword ptr ds:[unk_c9c2cc]
mov dword ptr [esi + 02Ch], eax
mov eax, dword ptr ds:[unk_c9c2d0]
mov dword ptr [esi + 030h], eax
mov eax, dword ptr ds:[unk_c9c2c8]
mov dword ptr [esi + 034h], eax
mov eax, dword ptr ds:[unk_8e37bc]
mov dword ptr [esi + 038h], eax
mov eax, dword ptr ds:[unk_c9af00]
mov dword ptr [esi + 03Ch], eax
mov eax, dword ptr ds:[unk_c9c2c4]
mov dword ptr [esi + 040h], eax
mov eax, dword ptr ds:[unk_c9c2c0]
mov dword ptr [esi + 044h], eax
mov eax, dword ptr ds:[unk_8e3780]
mov dword ptr [esi + 048h], eax
mov eax, dword ptr ds:[unk_8e36c0]
mov dword ptr [esi + 04Ch], eax
mov eax, dword ptr ds:[unk_c9aefc]
mov dword ptr [esi + 050h], eax
mov eax, dword ptr ds:[unk_8e2f14]
cmp dword ptr [eax], ebx
jne short loc_825b99
cmp eax, offset unk_8e2ec0
je short loc_825b99
push eax
call near ptr ___freetlocinfo
pop ecx
loc_825b99:
mov dword ptr ds:[unk_8e2f14], esi
call near ptr sub_82524d
loc_825ba4:
cmp dword ptr [ebp - 020h], ebx
jne short loc_825bb4
cmp esi, ebx
je short loc_825bb4
push esi
call near ptr _free
pop ecx
loc_825bb4:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_825bc2
mov eax, dword ptr [ebp - 020h]
db 0EBh,0Bh ; jmp 0x825bcd
.text ends
end
