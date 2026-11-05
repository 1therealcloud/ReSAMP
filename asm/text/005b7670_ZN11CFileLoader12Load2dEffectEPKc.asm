.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN10CModelInfo16Get2dEffectStoreEv:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CBaseModelInfo11Add2dEffectEP9C2dEffect:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern __ftol2:near
extern aDFFFD:byte
extern aDFFFDD:byte
extern aDFFFDDDDD:byte
extern aDFFFDDFFFFDDDD:byte
extern aDFFFDDFFFFFFFF:byte
extern aDFFFDFFD:byte
extern aDFFFDFFFFFDSSS:byte
extern aDFFFDFFFFFFFDD:byte
extern aDFFFDFFFFFFFFF:byte
extern aDFFFDS:byte
extern aFFFFDDDDDDDDD:byte
extern aParticle:byte
extern sscanf:near
extern strncpy:near
public _ZN11CFileLoader12Load2dEffectEPKc
public loc_5b7711
public loc_5b78c2
public loc_5b7900
public loc_5b7914
public loc_5b791f
public loc_5b7923
public loc_5b7938
public loc_5b7943
public loc_5b7a40
public loc_5b7a79
public loc_5b7af5
public loc_5b7b1b
public loc_5b7dc8
public loc_5b7e63
public loc_5b7eaa
public loc_5b7f15
public loc_5b7ff5
public loc_5b8004
.text segment byte public use32 'CODE'
_ZN11CFileLoader12Load2dEffectEPKc:
sub esp, 01CCh
push ebx
mov ebx, dword ptr [esp + 01D4h]
push esi
push edi
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 018h]
push edx
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 02Ch]
push ecx
push offset aDFFFD
push ebx
call near ptr sscanf
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push offset aParticle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
push eax
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
mov edx, dword ptr [esp + 040h]
mov edi, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
add esp, 024h
call near ptr _ZN10CModelInfo16Get2dEffectStoreEv
mov ecx, dword ptr [eax]
mov edx, ecx
shl edx, 6
inc ecx
lea esi, [edx + eax*1 + 4]
mov dword ptr [eax], ecx
push esi
mov ecx, edi
call near ptr _ZN14CBaseModelInfo11Add2dEffectEP9C2dEffect
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi], eax
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [esp + 018h]
mov dword ptr [esi + 8], edx
mov al, byte ptr [esp + 0Ch]
mov byte ptr [esi + 0Ch], al
mov eax, dword ptr [esp + 0Ch]
cmp eax, 0Ah
db 0Fh,087h,0EBh,08h,00h,00h ; ja 0x5b7ff5
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5b8004]
dd offset loc_5b8004
loc_5b7711:
xor eax, eax
mov dl, 020h
mov byte ptr [esp + 0ECh], dl
mov byte ptr [esp + 088h], dl
mov ecx, 8
lea edi, [esp + 0EDh]
rep stosd
mov byte ptr [esp + 0134h], dl
mov ecx, 8
lea edi, [esp + 089h]
rep stosd
mov byte ptr [esp + 0110h], dl
mov ecx, 8
lea edi, [esp + 0135h]
rep stosd
mov ecx, 8
lea edi, [esp + 0111h]
rep stosd
lea ecx, [esp + 0110h]
push ecx
lea edx, [esp + 0138h]
push edx
lea eax, [esp + 090h]
push eax
lea ecx, [esp + 0F8h]
push ecx
lea edx, [esp + 044h]
push edx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 040h]
push edx
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 034h]
push edx
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 040h]
push ecx
lea edx, [esp + 048h]
push edx
lea eax, [esp + 054h]
push eax
push offset aDFFFDFFFFFDSSS
push ebx
call near ptr sscanf
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 06Ch]
mov eax, dword ptr [esp + 068h]
mov dword ptr [esi + 010h], ecx
mov ecx, dword ptr [esp + 074h]
mov dword ptr [esi + 014h], edx
mov edx, dword ptr [esp + 070h]
mov dword ptr [esi + 018h], eax
mov ax, word ptr [esp + 078h]
push 0
push 040h
mov dword ptr [esi + 01Ch], ecx
mov dword ptr [esi + 020h], edx
mov word ptr [esi + 024h], ax
call near ptr _ZN10CMemoryMgr6MallocEj
mov edx, dword ptr [esp + 0138h]
mov dword ptr [esi + 028h], eax
mov ecx, eax
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 013Ch]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0140h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0144h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 0D4h]
lea ecx, [eax + 010h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0D8h]
add esp, 04Ch
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 090h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 094h]
mov dword ptr [ecx + 0Ch], edx
mov edx, dword ptr [esp + 0134h]
lea ecx, [eax + 020h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 0138h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 013Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0140h]
mov dword ptr [ecx + 0Ch], edx
mov ecx, dword ptr [esp + 0110h]
add eax, 030h
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 0114h]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 0118h]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esp + 011Ch]
pop edi
mov dword ptr [eax + 0Ch], edx
mov dword ptr [esi + 02Ch], 0
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
loc_5b78c2:
lea eax, [esp + 030h]
push eax
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 030h]
push edx
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 03Ch]
push edx
push offset aDFFFDDDDD
push ebx
call near ptr sscanf
add esp, 02Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5b7900:
mov al, byte ptr [ebx]
inc ebx
cmp al, 022h
jne short loc_5b7900
mov al, byte ptr [ebx]
cmp al, 022h
lea ecx, [esp + 088h]
je short loc_5b791f
loc_5b7914:
mov byte ptr [ecx], al
mov al, byte ptr [ebx + 1]
inc ecx
inc ebx
cmp al, 022h
jne short loc_5b7914
loc_5b791f:
mov byte ptr [ecx], 0
inc ebx
loc_5b7923:
mov cl, byte ptr [ebx]
inc ebx
cmp cl, 022h
jne short loc_5b7923
mov al, byte ptr [ebx]
cmp al, 022h
lea ecx, [esp + 0ECh]
je short loc_5b7943
loc_5b7938:
mov byte ptr [ecx], al
mov al, byte ptr [ebx + 1]
inc ecx
inc ebx
cmp al, 022h
jne short loc_5b7938
loc_5b7943:
mov byte ptr [ecx], 0
lea edx, [esp + 044h]
push edx
lea eax, [esp + 054h]
push eax
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 058h]
push edx
lea eax, [esp + 048h]
push eax
lea ecx, [esp + 054h]
push ecx
lea edx, [esp + 060h]
push edx
lea eax, [esp + 050h]
push eax
lea ecx, [esp + 04Ch]
push ecx
lea edx, [esi + 020h]
push edx
lea eax, [esi + 01Ch]
push eax
lea ecx, [esi + 018h]
push ecx
lea edx, [esi + 014h]
push edx
push offset aFFFFDDDDDDDDD
inc ebx
push ebx
call near ptr sscanf
mov cl, byte ptr [esp + 064h]
mov al, byte ptr [esp + 05Ch]
mov dl, byte ptr [esp + 060h]
mov byte ptr [esi + 011h], cl
mov cl, byte ptr [esp + 068h]
mov byte ptr [esi + 010h], al
mov al, byte ptr [esp + 06Ch]
mov byte ptr [esi + 029h], cl
mov cl, byte ptr [esp + 07Ch]
mov byte ptr [esi + 012h], dl
mov dl, byte ptr [esp + 070h]
mov byte ptr [esi + 013h], al
mov al, byte ptr [esp + 084h]
mov byte ptr [esi + 028h], cl
mov cl, byte ptr [esp + 078h]
mov byte ptr [esi + 026h], dl
mov dx, word ptr [esp + 074h]
mov byte ptr [esi + 027h], al
mov al, byte ptr [esp + 088h]
mov byte ptr [esi + 02Bh], cl
mov word ptr [esi + 024h], dx
mov dl, byte ptr [esp + 08Ch]
mov byte ptr [esi + 02Ah], al
mov al, byte ptr [esp + 080h]
lea ecx, [esp + 0C4h]
push 0
push ecx
mov byte ptr [esi + 02Ch], dl
mov byte ptr [esi + 02Dh], al
call near ptr _Z13RwTextureReadPKcS0_
add esp, 044h
lea edx, [esp + 0ECh]
push 0
push edx
mov dword ptr [esi + 030h], eax
call near ptr _Z13RwTextureReadPKcS0_
mov dword ptr [esi + 034h], eax
mov al, byte ptr [esp + 040h]
add esp, 8
test al, 4
je near ptr loc_5b7ff5
and byte ptr [esi + 024h], 0FDh
pop edi
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
loc_5b7a40:
add esi, 010h
push esi
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 030h]
push ecx
push offset aDFFFDS
push ebx
call near ptr sscanf
add esp, 020h
pop edi
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
loc_5b7a79:
lea edx, [esp + 0158h]
push edx
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 030h]
push ecx
lea edx, [esi + 030h]
push edx
lea eax, [esi + 02Ch]
push eax
lea ecx, [esi + 028h]
push ecx
lea edx, [esi + 024h]
push edx
lea eax, [esi + 020h]
push eax
lea ecx, [esi + 01Ch]
push ecx
lea edx, [esi + 018h]
push edx
lea eax, [esi + 014h]
push eax
lea ecx, [esi + 010h]
push ecx
lea edx, [esp + 050h]
push edx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 04Ch]
push edx
lea eax, [esp + 054h]
push eax
lea ecx, [esp + 060h]
push ecx
push offset aDFFFDDFFFFFFFF
push ebx
call near ptr sscanf
mov dl, byte ptr [esp + 070h]
mov byte ptr [esi + 034h], dl
lea edx, [esi + 038h]
lea ecx, [esp + 01A8h]
add esp, 050h
lea eax, [esp + 0158h]
sub edx, ecx
loc_5b7af5:
mov cl, byte ptr [eax]
mov byte ptr [eax + edx*1], cl
inc eax
test cl, cl
jne short loc_5b7af5
mov dl, byte ptr [esp + 028h]
mov al, byte ptr [esp + 024h]
pop edi
mov byte ptr [esi + 035h], dl
mov byte ptr [esi + 036h], al
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
loc_5b7b1b:
or eax, 0FFFFFFFFh
mov dword ptr [esp + 038h], eax
mov dword ptr [esp + 044h], eax
mov dword ptr [esp + 050h], eax
mov dword ptr [esp + 03Ch], eax
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 040h], eax
mov dword ptr [esp + 048h], eax
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 02Ch], eax
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 028h], eax
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 06Ch], eax
mov dword ptr [esp + 070h], eax
mov dword ptr [esp + 074h], eax
mov dword ptr [esp + 07Ch], eax
mov dword ptr [esp + 080h], eax
mov dword ptr [esp + 084h], eax
mov dword ptr [esp + 060h], eax
mov dword ptr [esp + 064h], eax
mov dword ptr [esp + 068h], eax
mov dword ptr [esp + 088h], eax
mov dword ptr [esp + 08Ch], eax
mov dword ptr [esp + 090h], eax
lea ecx, [esp + 090h]
push ecx
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 08Ch]
push eax
lea ecx, [esp + 080h]
push ecx
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 078h]
push eax
lea ecx, [esp + 098h]
push ecx
lea edx, [esp + 08Ch]
push edx
lea eax, [esp + 0A8h]
push eax
lea ecx, [esp + 084h]
push ecx
lea edx, [esp + 0A4h]
push edx
lea eax, [esp + 098h]
push eax
lea ecx, [esp + 050h]
push ecx
lea edx, [esp + 05Ch]
push edx
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 06Ch]
push ecx
lea edx, [esp + 06Ch]
push edx
lea eax, [esp + 078h]
push eax
lea ecx, [esp + 090h]
push ecx
lea edx, [esp + 08Ch]
push edx
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 090h]
push ecx
lea edx, [esp + 0A8h]
push edx
lea eax, [esp + 0A0h]
push eax
lea ecx, [esp + 0D8h]
push ecx
lea edx, [esp + 09Ch]
push edx
lea eax, [esp + 0C0h]
mov dword ptr [esp + 0E0h], 032h
push eax
lea ecx, [esp + 0C0h]
push ecx
lea edx, [esi + 030h]
push edx
lea eax, [esp + 0D0h]
push eax
lea ecx, [esp + 0138h]
push ecx
lea edx, [esp + 0164h]
push edx
lea eax, [esi + 010h]
push eax
lea ecx, [esp + 090h]
push ecx
lea edx, [esp + 0A0h]
push edx
lea eax, [esp + 09Ch]
push eax
lea ecx, [esp + 0A4h]
push ecx
lea edx, [esp + 0B0h]
push edx
push offset aDFFFDDFFFFDDDD
push ebx
call near ptr sscanf
fld dword ptr [esp + 0188h]
add esp, 0A0h
call near ptr __ftol2
fld dword ptr [esp + 0C0h]
mov byte ptr [esi + 012h], al
call near ptr __ftol2
fld dword ptr [esp + 05Ch]
mov byte ptr [esi + 013h], al
call near ptr __ftol2
mov cl, byte ptr [esp + 058h]
mov dl, byte ptr [esp + 038h]
mov byte ptr [esi + 014h], al
mov al, byte ptr [esp + 054h]
mov byte ptr [esi + 015h], al
mov al, byte ptr [esp + 078h]
mov byte ptr [esi + 02Eh], cl
mov cl, byte ptr [esp + 044h]
mov byte ptr [esi + 011h], dl
mov dl, byte ptr [esp + 050h]
mov byte ptr [esi + 02Fh], al
mov al, byte ptr [esp + 03Ch]
mov byte ptr [esi + 016h], cl
mov cl, byte ptr [esp + 04Ch]
mov byte ptr [esi + 017h], dl
mov dl, byte ptr [esp + 040h]
mov byte ptr [esi + 01Ah], al
mov al, byte ptr [esp + 048h]
mov byte ptr [esi + 01Bh], cl
mov cl, byte ptr [esp + 034h]
mov byte ptr [esi + 018h], dl
mov dl, byte ptr [esp + 02Ch]
mov byte ptr [esi + 019h], al
mov al, byte ptr [esp + 030h]
mov byte ptr [esi + 01Ch], cl
mov cl, byte ptr [esp + 024h]
mov byte ptr [esi + 01Dh], dl
mov dl, byte ptr [esp + 028h]
mov byte ptr [esi + 020h], al
mov al, byte ptr [esp + 020h]
mov byte ptr [esi + 021h], cl
mov cl, byte ptr [esp + 06Ch]
mov byte ptr [esi + 01Eh], dl
mov dl, byte ptr [esp + 07Ch]
mov byte ptr [esi + 01Fh], al
mov al, byte ptr [esp + 060h]
mov byte ptr [esi + 022h], cl
mov cl, byte ptr [esp + 088h]
mov byte ptr [esi + 025h], dl
mov dl, byte ptr [esp + 070h]
mov byte ptr [esi + 028h], al
mov al, byte ptr [esp + 080h]
mov byte ptr [esi + 02Bh], cl
mov cl, byte ptr [esp + 064h]
mov byte ptr [esi + 023h], dl
mov byte ptr [esi + 026h], al
mov byte ptr [esi + 029h], cl
mov dl, byte ptr [esp + 08Ch]
mov al, byte ptr [esp + 074h]
mov cl, byte ptr [esp + 084h]
mov byte ptr [esi + 02Ch], dl
mov dl, byte ptr [esp + 068h]
mov byte ptr [esi + 024h], al
mov al, byte ptr [esp + 090h]
pop edi
mov byte ptr [esi + 027h], cl
mov byte ptr [esi + 02Ah], dl
mov byte ptr [esi + 02Dh], al
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
loc_5b7dc8:
lea ecx, [esp + 05Ch]
push ecx
lea edx, [esp + 08Ch]
push edx
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 064h]
push ecx
lea edx, [esi + 028h]
push edx
lea eax, [esi + 024h]
push eax
lea ecx, [esi + 020h]
push ecx
lea edx, [esi + 01Ch]
push edx
lea eax, [esi + 018h]
push eax
lea ecx, [esi + 014h]
push ecx
lea edx, [esi + 010h]
push edx
lea eax, [esp + 038h]
push eax
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 044h]
push edx
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 058h]
push ecx
push offset aDFFFDFFFFFFFDD
push ebx
call near ptr sscanf
mov dx, word ptr [esp + 0A0h]
mov al, byte ptr [esp + 09Ch]
mov cl, byte ptr [esp + 0A4h]
mov word ptr [esi + 02Ch], dx
push 8
lea edx, [esp + 0D4h]
mov byte ptr [esi + 02Eh], al
mov byte ptr [esi + 02Fh], cl
push edx
add esi, 030h
push esi
call near ptr strncpy
add esp, 054h
pop edi
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
loc_5b7e63:
lea eax, [esp + 0C8h]
push eax
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 020h]
push edx
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 024h]
push ecx
lea edx, [esp + 030h]
push edx
push offset aDFFFDD
push ebx
call near ptr sscanf
mov eax, dword ptr [esp + 0E8h]
add esp, 020h
pop edi
mov dword ptr [esi + 010h], eax
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
loc_5b7eaa:
lea ecx, [esp + 0B4h]
push ecx
lea edx, [esp + 0DCh]
push edx
lea eax, [esp + 0D8h]
push eax
lea ecx, [esp + 018h]
push ecx
lea edx, [esp + 028h]
push edx
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 038h]
push edx
push offset aDFFFDFFD
push ebx
call near ptr sscanf
mov eax, dword ptr [esp + 0F8h]
mov ecx, dword ptr [esp + 0100h]
mov dl, byte ptr [esp + 0DCh]
add esp, 028h
pop edi
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], ecx
mov byte ptr [esi + 018h], dl
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
loc_5b7f15:
lea eax, [esp + 0B8h]
push eax
lea ecx, [esp + 0B4h]
push ecx
lea edx, [esp + 0DCh]
push edx
lea eax, [esp + 0F0h]
push eax
lea ecx, [esp + 0DCh]
push ecx
lea edx, [esp + 0C0h]
push edx
lea eax, [esp + 0DCh]
push eax
lea ecx, [esp + 0F8h]
push ecx
lea edx, [esp + 0DCh]
push edx
lea eax, [esp + 0104h]
push eax
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 044h]
push edx
lea eax, [esp + 040h]
push eax
lea ecx, [esp + 048h]
push ecx
lea edx, [esp + 054h]
push edx
push offset aDFFFDFFFFFFFFF
push ebx
call near ptr sscanf
mov eax, dword ptr [esp + 0124h]
mov ecx, dword ptr [esp + 0100h]
mov edx, dword ptr [esp + 0120h]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [esp + 0108h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esp + 0128h]
mov dword ptr [esi + 028h], eax
mov eax, dword ptr [esp + 0FCh]
mov dword ptr [esi + 014h], ecx
mov ecx, dword ptr [esp + 0F0h]
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 0110h]
add esp, 044h
test eax, eax
mov dword ptr [esi + 020h], ecx
mov ecx, dword ptr [esp + 0D4h]
mov dword ptr [esi + 024h], edx
mov edx, dword ptr [esp + 0B0h]
setne al
mov dword ptr [esi + 02Ch], ecx
mov dword ptr [esi + 030h], edx
mov byte ptr [esi + 034h], al
loc_5b7ff5:
pop edi
pop esi
pop ebx
add esp, 01CCh
jmp near ptr _ZN9CTxdStore13PopCurrentTxdEv
nop
loc_5b8004:
dd offset loc_5b78c2
dd offset loc_5b7a40
dd offset loc_5b7ff5
dd offset loc_5b7a79
dd offset loc_5b7ff5
dd offset loc_5b7b1b
dd offset loc_5b7dc8
dd offset loc_5b7711
dd offset loc_5b7e63
dd offset loc_5b7eaa
dd offset loc_5b7f15
.text ends
end
