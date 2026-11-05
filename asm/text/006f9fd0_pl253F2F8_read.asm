.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwStreamReadP8RwStreamPvj:near
extern _Z12RwStreamSkipP8RwStreamj:near
extern _Z13RwTextureReadPKcS0_:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern aParticle:byte
extern g2dEffectPluginOffset:byte
extern index:byte
extern strncpy:near
public _pl253F2F8_read
public loc_6f9ff2
public loc_6fa067
public loc_6fa15f
public loc_6fa20b
public loc_6fa220
public loc_6fa250
public loc_6fa263
public loc_6fa2f8
public loc_6fa322
public loc_6fa3cc
public loc_6fa412
public loc_6fa446
public loc_6fa4d5
public loc_6fa58f
public loc_6fa5bf
public loc_6fa5f7
public loc_6fa609
.text segment byte public use32 'CODE'
_pl253F2F8_read:
mov eax, dword ptr ds:[index]
sub esp, 017Ch
cmp eax, -1
jne short loc_6f9ff2
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
add esp, 4
mov dword ptr ds:[index], eax
loc_6f9ff2:
push ebx
mov ebx, dword ptr [esp + 0184h]
push 4
lea eax, [esp + 0Ch]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 014h]
add esp, 0Ch
test eax, eax
jbe near ptr loc_6fa609
shl eax, 6
add eax, 4
push 0
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr [esp + 010h]
mov ecx, eax
add esp, 8
test edx, edx
mov dword ptr [esp + 020h], ecx
lea eax, [ecx + 4]
mov dword ptr [esp + 010h], 0
jbe near ptr loc_6fa5f7
push ebp
push esi
lea esi, [eax + 030h]
push edi
lea edi, [eax + 038h]
mov ebp, eax
lea ecx, [esp + 011Ch]
sub eax, ecx
add eax, 010h
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 018h], eax
loc_6fa067:
push 0Ch
push ebp
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
push 4
lea edx, [esp + 040h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov al, byte ptr [esp + 048h]
push 4
lea ecx, [esp + 02Ch]
push ecx
push ebx
mov byte ptr [ebp + 0Ch], al
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov al, byte ptr [ebp + 0Ch]
add esp, 024h
test al, al
jne near ptr loc_6fa220
mov eax, dword ptr [esp + 010h]
cmp eax, 050h
jne near ptr loc_6fa15f
push eax
lea edx, [esp + 038h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 044h]
mov edx, dword ptr [esp + 048h]
mov dword ptr [ebp + 010h], eax
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ebp + 01Ch], eax
mov al, byte ptr [esp + 055h]
mov dword ptr [ebp + 014h], ecx
mov ecx, dword ptr [esp + 050h]
mov byte ptr [ebp + 027h], al
movzx ax, byte ptr [esp + 08Ah]
mov dword ptr [ebp + 020h], ecx
mov cl, byte ptr [esp + 056h]
mov byte ptr [ebp + 028h], cl
movzx cx, byte ptr [esp + 058h]
shl eax, 8
mov dword ptr [ebp + 018h], edx
mov dl, byte ptr [esp + 054h]
mov byte ptr [ebp + 026h], dl
mov dl, byte ptr [esp + 057h]
mov byte ptr [ebp + 029h], dl
mov dl, byte ptr [esp + 089h]
add eax, ecx
mov word ptr [ebp + 024h], ax
mov al, byte ptr [esp + 08Bh]
mov byte ptr [ebp + 02Bh], al
mov eax, dword ptr [esp + 08Ch]
mov byte ptr [ebp + 02Ah], dl
mov byte ptr [ebp + 02Ch], al
mov byte ptr [ebp + 02Dh], ah
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
mov ecx, dword ptr ds:[index]
push ecx
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
lea edx, [esp + 05Dh]
push 0
push edx
call near ptr _Z13RwTextureReadPKcS0_
mov dword ptr [ebp + 030h], eax
push 0
lea eax, [esp + 081h]
push eax
jmp near ptr loc_6fa20b
loc_6fa15f:
cmp eax, 04Ch
jne near ptr loc_6fa58f
push eax
lea ecx, [esp + 038h]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 048h]
mov dword ptr [ebp + 010h], edx
mov edx, dword ptr [esp + 04Ch]
mov dword ptr [ebp + 014h], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [ebp + 01Ch], edx
mov dl, byte ptr [esp + 055h]
mov dword ptr [ebp + 020h], eax
mov al, byte ptr [esp + 056h]
mov byte ptr [ebp + 027h], dl
movzx dx, byte ptr [esp + 08Ah]
mov byte ptr [ebp + 028h], al
movzx ax, byte ptr [esp + 058h]
mov dword ptr [ebp + 018h], ecx
mov cl, byte ptr [esp + 054h]
mov byte ptr [ebp + 026h], cl
mov cl, byte ptr [esp + 057h]
shl edx, 8
mov byte ptr [ebp + 029h], cl
mov cl, byte ptr [esp + 089h]
add edx, eax
mov word ptr [ebp + 024h], dx
mov byte ptr [ebp + 02Ah], cl
mov byte ptr [ebp + 02Bh], 0
mov byte ptr [ebp + 02Ch], 0
mov byte ptr [ebp + 02Dh], 064h
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
mov edx, dword ptr ds:[index]
push edx
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
lea eax, [esp + 05Dh]
push 0
push eax
call near ptr _Z13RwTextureReadPKcS0_
push 0
lea ecx, [esp + 081h]
mov dword ptr [ebp + 030h], eax
push ecx
loc_6fa20b:
call near ptr _Z13RwTextureReadPKcS0_
add esp, 020h
mov dword ptr [ebp + 034h], eax
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
jmp near ptr loc_6fa5bf
loc_6fa220:
cmp al, 1
jne short loc_6fa263
mov eax, dword ptr [esp + 010h]
cmp eax, 018h
jne near ptr loc_6fa58f
push eax
lea edx, [esp + 0120h]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
add esp, 0Ch
lea eax, [esp + 011Ch]
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6fa250:
mov cl, byte ptr [eax]
mov edx, dword ptr [esp + 018h]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_6fa250
jmp near ptr loc_6fa5bf
loc_6fa263:
cmp al, 7
jne near ptr loc_6fa2f8
mov eax, dword ptr [esp + 010h]
cmp eax, 058h
jne near ptr loc_6fa58f
push eax
lea eax, [esp + 0138h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov ecx, dword ptr [esp + 0140h]
mov edx, dword ptr [esp + 0144h]
mov eax, dword ptr [esp + 0148h]
mov dword ptr [ebp + 010h], ecx
mov ecx, dword ptr [esp + 014Ch]
mov dword ptr [ebp + 014h], edx
mov edx, dword ptr [esp + 0150h]
mov dword ptr [ebp + 018h], eax
mov ax, word ptr [esp + 0154h]
push 0
push 040h
mov dword ptr [ebp + 01Ch], ecx
mov dword ptr [ebp + 020h], edx
mov word ptr [ebp + 024h], ax
mov dword ptr [ebp + 02Ch], 0
call near ptr _ZN10CMemoryMgr6MallocEj
mov ecx, 010h
lea esi, [esp + 015Eh]
mov edi, eax
mov dword ptr [ebp + 028h], eax
rep movsd
mov edi, dword ptr [esp + 038h]
mov esi, dword ptr [esp + 034h]
add esp, 014h
jmp near ptr loc_6fa5bf
loc_6fa2f8:
cmp al, 6
jne near ptr loc_6fa3cc
mov eax, dword ptr [esp + 010h]
cmp eax, 02Ch
mov byte ptr [esp + 0ACh], 0
mov byte ptr [esp + 0ADh], 018h
je short loc_6fa322
cmp eax, 028h
jne near ptr loc_6fa58f
loc_6fa322:
push eax
lea ecx, [esp + 088h]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 094h]
mov edx, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 098h]
mov dword ptr [ebp + 014h], eax
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [ebp + 010h], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ebp + 020h], eax
mov ax, word ptr [esp + 0ACh]
mov dword ptr [ebp + 018h], ecx
mov ecx, dword ptr [esp + 0A4h]
mov dword ptr [ebp + 01Ch], edx
mov edx, dword ptr [esp + 0A8h]
mov word ptr [ebp + 02Ch], ax
push 8
lea eax, [esp + 0B4h]
mov dword ptr [ebp + 024h], ecx
mov cl, byte ptr [esp + 0B2h]
mov dword ptr [ebp + 028h], edx
mov dl, byte ptr [esp + 0B3h]
push eax
push esi
mov byte ptr [ebp + 02Eh], cl
mov byte ptr [ebp + 02Fh], dl
call near ptr strncpy
mov cl, byte ptr [esp + 0C4h]
mov dl, byte ptr [esp + 0C5h]
mov al, byte ptr [esp + 0C6h]
add esp, 018h
mov byte ptr [edi], cl
mov byte ptr [ebp + 039h], dl
mov byte ptr [ebp + 03Ah], al
jmp near ptr loc_6fa5bf
loc_6fa3cc:
cmp al, 9
jne short loc_6fa412
mov eax, dword ptr [esp + 010h]
cmp eax, 0Ch
jne near ptr loc_6fa58f
push eax
lea ecx, [esp + 0B4h]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [esp + 0BCh]
mov eax, dword ptr [esp + 0C0h]
mov cl, byte ptr [esp + 0C4h]
add esp, 0Ch
mov dword ptr [ebp + 010h], edx
mov dword ptr [ebp + 014h], eax
mov byte ptr [ebp + 018h], cl
jmp near ptr loc_6fa5bf
loc_6fa412:
cmp al, 4
je near ptr loc_6fa5bf
cmp al, 8
jne short loc_6fa446
mov eax, dword ptr [esp + 010h]
cmp eax, 4
jne near ptr loc_6fa58f
push eax
lea edx, [esp + 02Ch]
push edx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov eax, dword ptr [esp + 034h]
add esp, 0Ch
mov dword ptr [ebp + 010h], eax
jmp near ptr loc_6fa5bf
loc_6fa446:
cmp al, 0Ah
jne near ptr loc_6fa4d5
mov eax, dword ptr [esp + 010h]
cmp eax, 028h
jne near ptr loc_6fa58f
push eax
lea ecx, [esp + 0C0h]
push ecx
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov dl, byte ptr [esp + 0ECh]
mov eax, dword ptr [esp + 0C8h]
mov ecx, dword ptr [esp + 0CCh]
mov byte ptr [ebp + 034h], dl
mov edx, dword ptr [esp + 0D0h]
mov dword ptr [ebp + 010h], eax
mov eax, dword ptr [esp + 0D4h]
mov dword ptr [ebp + 014h], ecx
mov ecx, dword ptr [esp + 0D8h]
mov dword ptr [ebp + 018h], edx
mov edx, dword ptr [esp + 0DCh]
mov dword ptr [ebp + 01Ch], eax
mov eax, dword ptr [esp + 0E0h]
mov dword ptr [ebp + 020h], ecx
mov ecx, dword ptr [esp + 0E4h]
mov dword ptr [ebp + 024h], edx
mov edx, dword ptr [esp + 0E8h]
add esp, 0Ch
mov dword ptr [ebp + 028h], eax
mov dword ptr [ebp + 02Ch], ecx
mov dword ptr [esi], edx
jmp near ptr loc_6fa5bf
loc_6fa4d5:
cmp al, 3
jne near ptr loc_6fa5bf
mov eax, dword ptr [esp + 010h]
cmp eax, 038h
jne near ptr loc_6fa58f
push eax
lea eax, [esp + 0E8h]
push eax
push ebx
call near ptr _Z12RwStreamReadP8RwStreamPvj
mov edx, dword ptr [esp + 0F8h]
mov ecx, dword ptr [esp + 0F4h]
mov eax, dword ptr [esp + 0FCh]
mov dword ptr [ebp + 014h], edx
mov edx, dword ptr [esp + 0104h]
mov dword ptr [ebp + 010h], ecx
mov ecx, dword ptr [esp + 0100h]
mov dword ptr [ebp + 020h], edx
mov edx, dword ptr [esp + 0110h]
mov dword ptr [ebp + 018h], eax
mov eax, dword ptr [esp + 0108h]
mov dword ptr [ebp + 01Ch], ecx
mov ecx, dword ptr [esp + 010Ch]
mov dword ptr [ebp + 02Ch], edx
mov dl, byte ptr [esp + 0120h]
mov dword ptr [ebp + 024h], eax
mov eax, dword ptr [esp + 0114h]
mov dword ptr [ebp + 028h], ecx
mov cl, byte ptr [esp + 0F0h]
mov byte ptr [ebp + 035h], dl
push 8
lea edx, [esp + 011Ch]
mov dword ptr [esi], eax
mov al, byte ptr [esp + 0128h]
mov byte ptr [ebp + 034h], cl
mov cl, byte ptr [esp + 012Ah]
push edx
push edi
mov byte ptr [ebp + 036h], al
mov byte ptr [ebp + 037h], cl
call near ptr strncpy
add esp, 018h
jmp short loc_6fa5bf
loc_6fa58f:
push eax
push ebx
call near ptr _Z12RwStreamSkipP8RwStreamj
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 024h]
sub eax, 040h
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [esp + 01Ch]
add esp, 8
dec edx
sub ebp, 040h
sub esi, 040h
sub edi, 040h
dec eax
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 014h], eax
loc_6fa5bf:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 01Ch]
add edx, 040h
inc eax
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 014h]
add esi, 040h
add edi, 040h
add ebp, 040h
cmp eax, edx
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 024h], edi
jb near ptr loc_6fa067
mov ecx, dword ptr [esp + 02Ch]
pop edi
pop esi
pop ebp
loc_6fa5f7:
mov eax, dword ptr [esp + 018Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr ds:[g2dEffectPluginOffset]
mov dword ptr [edx + eax*1], ecx
loc_6fa609:
mov eax, ebx
pop ebx
add esp, 017Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
