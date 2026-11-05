.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern MI_GRASSHOUSE:byte
extern _CSurfaceData__getFrictionEffect:near
extern _ZN16CAEAudioHardware17IsSoundBankLoadedEts:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _miBballCol:byte
extern _miImyBbox:byte
extern _miPunchbagnu:byte
extern fZero:byte
extern g_surfaceInfos:byte
extern sub_4da030:near
extern sub_4da540:near
extern sub_4da830:near
extern sub_4db150:near
extern sub_4db450:near
extern unk_858cc8:byte
public sub_4dba10
public loc_4dba60
public loc_4dba6c
public loc_4dba72
public loc_4dbaed
public loc_4dbb0d
public loc_4dbb24
public loc_4dbb2b
public loc_4dbb39
public loc_4dbb40
public loc_4dbb58
public loc_4dbb5f
public loc_4dbb73
public loc_4dbb7a
public loc_4dbbb4
public loc_4dbbb8
public loc_4dbbce
public loc_4dbbd2
public loc_4dbbe8
public loc_4dbbec
public loc_4dbc02
public loc_4dbc06
public loc_4dbc23
public loc_4dbc27
public loc_4dbc32
public loc_4dbc34
public loc_4dbc75
public loc_4dbd0d
public loc_4dbd21
public loc_4dbd67
public loc_4dbdca
public loc_4dbdd8
public loc_4dbde5
public loc_4dbde8
.text segment byte public use32 'CODE'
sub_4dba10:
push ecx
push esi
mov esi, ecx
push 2
push 027h
mov ecx, offset AEAudioHardware
mov dword ptr [esp + 0Ch], esi
call near ptr _ZN16CAEAudioHardware17IsSoundBankLoadedEts
test al, al
je near ptr loc_4dbde8
cmp dword ptr [esi + 0204h], 012Ch
je near ptr loc_4dbde8
fld dword ptr [esp + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jnp near ptr loc_4dbde8
push ebx
mov bl, byte ptr [esp + 01Ch]
push ebp
mov ebp, dword ptr [esp + 018h]
push edi
xor edi, edi
loc_4dba60:
test edi, edi
jne short loc_4dba6c
mov esi, dword ptr [esp + 018h]
mov eax, ebp
jmp short loc_4dba72
loc_4dba6c:
mov eax, dword ptr [esp + 018h]
mov esi, ebp
loc_4dba72:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_4dbb40
test eax, eax
je near ptr loc_4dbb0d
mov dl, byte ptr [eax + 036h]
and dl, 7
cmp dl, 1
jne short loc_4dbb0d
mov ecx, dword ptr [esp + 02Ch]
test ecx, ecx
je short loc_4dbb0d
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
add eax, 020h
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 041h
jne short loc_4dbb0d
cmp dword ptr [esi + 0594h], 0Ah
je short loc_4dbb2b
test edi, edi
jne short loc_4dbaed
movzx eax, bl
push eax
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__getFrictionEffect
cmp eax, 1
je short loc_4dbb0d
mov byte ptr [esp + 020h], 043h
jmp near ptr loc_4dbc34
loc_4dbaed:
cmp edi, 1
jne short loc_4dbb0d
movzx ecx, byte ptr [esp + 020h]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__getFrictionEffect
cmp eax, edi
je short loc_4dbb0d
mov bl, 043h
jmp near ptr loc_4dbc34
loc_4dbb0d:
cmp dword ptr [esi + 0594h], 0Ah
je short loc_4dbb2b
test edi, edi
jne short loc_4dbb24
mov byte ptr [esp + 020h], 03Fh
jmp near ptr loc_4dbc34
loc_4dbb24:
mov bl, 03Fh
jmp near ptr loc_4dbc34
loc_4dbb2b:
test edi, edi
jne short loc_4dbb39
mov byte ptr [esp + 020h], 0BCh
jmp near ptr loc_4dbc34
loc_4dbb39:
mov bl, 0BCh
jmp near ptr loc_4dbc34
loc_4dbb40:
mov ax, word ptr [esi + 022h]
cmp ax, 0158h
jne short loc_4dbb5f
test edi, edi
jne short loc_4dbb58
mov byte ptr [esp + 020h], 02Dh
jmp near ptr loc_4dbc34
loc_4dbb58:
mov bl, 02Dh
jmp near ptr loc_4dbc34
loc_4dbb5f:
cmp ax, 016Bh
jne short loc_4dbb7a
test edi, edi
jne short loc_4dbb73
mov byte ptr [esp + 020h], 0BEh
jmp near ptr loc_4dbc34
loc_4dbb73:
mov bl, 0BEh
jmp near ptr loc_4dbc34
loc_4dbb7a:
cmp ax, 0156h
je near ptr loc_4dbc27
cmp ax, 016Ch
je near ptr loc_4dbc27
cmp ax, 0157h
je near ptr loc_4dbc27
movzx edx, word ptr ds:[_miBballCol]
movsx eax, ax
cmp eax, edx
jne short loc_4dbbb8
test edi, edi
jne short loc_4dbbb4
mov byte ptr [esp + 020h], 0C1h
jmp near ptr loc_4dbc34
loc_4dbbb4:
mov bl, 0C1h
jmp short loc_4dbc34
loc_4dbbb8:
movzx ecx, word ptr ds:[_miPunchbagnu]
cmp eax, ecx
jne short loc_4dbbd2
test edi, edi
jne short loc_4dbbce
mov byte ptr [esp + 020h], 0C2h
jmp short loc_4dbc34
loc_4dbbce:
mov bl, 0C2h
jmp short loc_4dbc34
loc_4dbbd2:
movzx edx, word ptr ds:[MI_GRASSHOUSE]
cmp eax, edx
jne short loc_4dbbec
test edi, edi
jne short loc_4dbbe8
mov byte ptr [esp + 020h], 0AFh
jmp short loc_4dbc34
loc_4dbbe8:
mov bl, 0AFh
jmp short loc_4dbc34
loc_4dbbec:
movzx ecx, word ptr ds:[_miImyBbox]
cmp eax, ecx
jne short loc_4dbc06
test edi, edi
jne short loc_4dbc02
mov byte ptr [esp + 020h], 02Bh
jmp short loc_4dbc34
loc_4dbc02:
mov bl, 02Bh
jmp short loc_4dbc34
loc_4dbc06:
mov ecx, esi
call near ptr sub_4da030
test al, al
je short loc_4dbc34
mov al, byte ptr [esi + 040h]
test al, al
jns short loc_4dbc34
test edi, edi
jne short loc_4dbc23
mov byte ptr [esp + 020h], 0C0h
jmp short loc_4dbc34
loc_4dbc23:
mov bl, 0C0h
jmp short loc_4dbc34
loc_4dbc27:
test edi, edi
jne short loc_4dbc32
mov byte ptr [esp + 020h], 0BFh
jmp short loc_4dbc34
loc_4dbc32:
mov bl, 0BFh
loc_4dbc34:
inc edi
cmp edi, 2
jl near ptr loc_4dba60
mov al, byte ptr [esp + 038h]
test al, al
mov byte ptr [esp + 024h], bl
je short loc_4dbc75
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push eax
mov eax, dword ptr [esp + 020h]
push ecx
mov ecx, dword ptr [esp + 01Ch]
push edx
push ebp
push eax
call near ptr sub_4db150
pop edi
pop ebp
pop ebx
pop esi
pop ecx
ret 028h
loc_4dbc75:
mov ebx, dword ptr [esp + 03Ch]
test bl, bl
mov edi, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 024h]
je near ptr loc_4dbd21
mov edx, dword ptr [esp + 018h]
lea ecx, [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 014h]
push esi
push edi
push ebp
push edx
call near ptr sub_4da830
cmp al, 2
jne short loc_4dbd0d
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, dword ptr [esp + 010h]
lea eax, [ecx + ecx*4]
lea eax, [edi + eax*4]
add edx, 064h
mov dword ptr [eax + 0214h], edx
mov esi, dword ptr [eax + 0210h]
test esi, esi
je near ptr loc_4dbde5
mov edx, dword ptr [esp + 028h]
push ebx
push edx
mov edx, dword ptr [esp + 038h]
push edx
xor edx, edx
mov dl, byte ptr [eax + 021Ah]
lea ecx, [ecx + ecx*4 + 082h]
push edx
xor edx, edx
mov dl, byte ptr [eax + 0219h]
mov eax, dword ptr [eax + 020Ch]
push edx
mov edx, dword ptr [edi + ecx*4]
push eax
push edx
push esi
mov ecx, edi
call near ptr sub_4da540
pop edi
pop ebp
pop ebx
pop esi
pop ecx
ret 028h
loc_4dbd0d:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 030h]
push ebx
push eax
push ecx
mov ecx, dword ptr [esp + 01Ch]
jmp near ptr loc_4dbdd8
loc_4dbd21:
mov ecx, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 010h]
lea eax, [esp + 038h]
push eax
push esi
push edi
push ebp
push ecx
mov ecx, ebx
call near ptr sub_4da830
movsx eax, al
dec eax
je near ptr loc_4dbdca
dec eax
je short loc_4dbd67
mov edx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 018h]
push edx
push eax
push esi
push edi
push ebp
push ecx
mov ecx, ebx
call near ptr sub_4db150
pop edi
pop ebp
pop ebx
pop esi
pop ecx
ret 028h
loc_4dbd67:
mov ecx, dword ptr [esp + 038h]
lea edx, [ecx + ecx*4]
lea eax, [ebx + edx*4]
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 064h
mov dword ptr [eax + 0214h], edx
mov esi, dword ptr [eax + 0210h]
test esi, esi
je short loc_4dbde5
mov edx, dword ptr [esp + 028h]
push 0
push edx
mov edx, dword ptr [esp + 038h]
push edx
xor edx, edx
mov dl, byte ptr [eax + 021Ah]
lea ecx, [ecx + ecx*4 + 082h]
push edx
xor edx, edx
mov dl, byte ptr [eax + 0219h]
mov eax, dword ptr [eax + 020Ch]
push edx
mov edx, dword ptr [ebx + ecx*4]
push eax
push edx
push esi
mov ecx, ebx
call near ptr sub_4da540
pop edi
pop ebp
pop ebx
pop esi
pop ecx
ret 028h
loc_4dbdca:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 030h]
push 0
push eax
push ecx
mov ecx, ebx
loc_4dbdd8:
mov edx, dword ptr [esp + 024h]
push esi
push edi
push ebp
push edx
call near ptr sub_4db450
loc_4dbde5:
pop edi
pop ebp
pop ebx
loc_4dbde8:
pop esi
pop ecx
ret 028h
db 090h,090h,090h
.text ends
end
