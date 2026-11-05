.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeAsmRegister@D3DXShader@@QAE@KKKHPAVCNode@1@@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?GetRegisterInfo@CFragmentInfo@D3DXShader@@QAEJPAVCTErrors@2@PAVCFragmentConstants@2@PAUD3DXTOKEN@2@PBDPAVCNode@2@PAK55@Z:near
extern _Znwj:near
extern _isalpha:near
extern _isdigit:near
extern aAbs:byte
extern aBias:byte
extern aBx2:byte
extern aDa:byte
extern aDb:byte
extern aDw:byte
extern aDz:byte
extern aInvalidRegis_0:byte
extern aInvalidRegis_1:byte
extern aInvalidRegis_2:byte
extern aTemporaryAndCo:byte
extern aX2:byte
extern atoi:near
extern unk_879450:byte
extern unk_879454:byte
extern unk_879458:byte
extern unk_879494:byte
public ?DecodeRegister@CAssembler@D3DXShader@@IAEPAVCNode@2@PAUD3DXTOKEN@2@PAV32@@Z
public loc_771a8c
public loc_771afd
public loc_771b26
public loc_771b2e
public loc_771b34
public loc_771b66
public loc_771b7a
public loc_771b8d
public loc_771b9d
public loc_771ba1
public loc_771ba8
public loc_771bae
public loc_771bc3
public loc_771bcb
public loc_771bcf
public loc_771bd8
public loc_771bfa
public loc_771bfe
public loc_771c05
public loc_771c15
public loc_771c57
public loc_771c63
public loc_771c67
public loc_771c70
public loc_771c83
public loc_771c8f
public loc_771c98
public loc_771ccc
public loc_771cde
public loc_771cf0
public loc_771d00
public loc_771d09
public loc_771d15
public loc_771d1a
public loc_771d2b
public loc_771d39
public loc_771d47
public loc_771d53
public loc_771d5a
public loc_771d6e
public loc_771d78
public loc_771d82
public loc_771d89
public loc_771d8c
public loc_771d9f
public loc_771dc3
public loc_771ddb
public loc_771df3
public loc_771e04
public loc_771e0b
public loc_771e3e
public loc_771e43
public loc_771e4b
public loc_771e6b
public loc_771e73
public loc_771e76
public loc_771ea5
public loc_771ec7
public loc_771ef7
public loc_771f09
public loc_771f20
public loc_771f2a
public loc_771f2e
public loc_771f30
public loc_771f41
.text segment byte public use32 'CODE'
?DecodeRegister@CAssembler@D3DXShader@@IAEPAVCNode@2@PAUD3DXTOKEN@2@PAV32@@Z:
push ebp
mov ebp, esp
sub esp, 03Ch
push ebx
push esi
xor ebx, ebx
mov esi, ecx
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx + 8]
xor eax, eax
cmp byte ptr [edx], bl
push edi
mov edi, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 0Ch], esi
mov dword ptr [ebp - 8], eax
mov dword ptr [ebp - 4], ebx
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 028h], ebx
mov dword ptr [ebp - 02Ch], 1
mov dword ptr [ebp - 020h], ebx
mov dword ptr [ebp - 024h], ebx
mov dword ptr [ebp - 018h], edx
mov dword ptr [ebp - 01Ch], edx
mov dword ptr [ebp - 014h], edx
jne near ptr loc_771b2e
loc_771a8c:
cmp dword ptr [esi + 078h], ebx
je near ptr loc_771ea5
cmp eax, 3
je near ptr loc_771ea5
cmp eax, 5
je near ptr loc_771ea5
cmp eax, 6
je near ptr loc_771ea5
cmp eax, 8
je near ptr loc_771ea5
cmp eax, 9
je near ptr loc_771ea5
cmp eax, 4
je near ptr loc_771ea5
cmp eax, 0Fh
je near ptr loc_771ea5
cmp eax, 012h
je near ptr loc_771ea5
cmp eax, 013h
je near ptr loc_771ea5
push offset aTemporaryAndCo
push 07D5h
push dword ptr [ebp + 8]
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
loc_771afd:
push 02Ch
mov dword ptr [esi + 04Ch], 1
call near ptr _Znwj
cmp eax, ebx
pop ecx
je near ptr loc_771f2a
push ebx
push ebx
push ebx
push ebx
push -1
mov ecx, eax
call near ptr ??0CNodeAsmRegister@D3DXShader@@QAE@KKKHPAVCNode@1@@Z
jmp near ptr loc_771f41
loc_771b26:
cmp al, 05Fh
je short loc_771b34
inc edx
mov dword ptr [ebp - 014h], edx
loc_771b2e:
mov al, byte ptr [edx]
db 03Ah,0C3h ; cmp al, bl
jne short loc_771b26
loc_771b34:
mov eax, edx
sub eax, dword ptr [ebp - 01Ch]
cmp eax, 0Fh
ja near ptr loc_771e76
mov esi, dword ptr [ebp - 01Ch]
mov ecx, eax
mov ebx, ecx
shr ecx, 2
lea edi, [ebp - 03Ch]
rep movsd
mov ecx, ebx
and ecx, 3
xor ebx, ebx
cmp byte ptr [edx], bl
rep movsb
mov byte ptr [ebp + eax*1 - 03Ch], bl
je short loc_771b66
inc edx
mov dword ptr [ebp - 014h], edx
loc_771b66:
cmp dword ptr [ebp - 02Ch], ebx
mov dword ptr [ebp - 01Ch], edx
je near ptr loc_771d9f
cmp byte ptr [ebp - 03Ch], bl
lea esi, [ebp - 03Ch]
je short loc_771b9d
loc_771b7a:
movsx eax, byte ptr [esi]
push eax
call near ptr _isalpha
test eax, eax
pop ecx
je short loc_771b8d
inc esi
cmp byte ptr [esi], bl
jne short loc_771b7a
loc_771b8d:
cmp byte ptr [esi], bl
je short loc_771b9d
push esi
call near ptr atoi
pop ecx
mov dword ptr [ebp - 4], eax
jmp short loc_771ba1
loc_771b9d:
or dword ptr [ebp - 4], 0FFFFFFFFh
loc_771ba1:
cmp byte ptr [esi], bl
je short loc_771ba8
mov byte ptr [esi], bl
inc esi
loc_771ba8:
mov al, byte ptr [esi]
db 03Ah,0C3h ; cmp al, bl
je short loc_771bcb
loc_771bae:
movsx eax, al
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_771bc3
inc esi
mov al, byte ptr [esi]
db 03Ah,0C3h ; cmp al, bl
jne short loc_771bae
loc_771bc3:
cmp byte ptr [esi], bl
jne near ptr loc_771e73
loc_771bcb:
xor edi, edi
xor edx, edx
loc_771bcf:
mov esi, dword ptr [edx + unk_879450]
lea eax, [ebp - 03Ch]
loc_771bd8:
mov bl, byte ptr [eax]
mov cl, bl
cmp bl, byte ptr [esi]
jne short loc_771bfe
xor ebx, ebx
db 03Ah,0CBh ; cmp cl, bl
je short loc_771bfa
mov bl, byte ptr [eax + 1]
mov cl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_771bfe
inc eax
inc eax
inc esi
xor ebx, ebx
inc esi
db 03Ah,0CBh ; cmp cl, bl
jne short loc_771bd8
loc_771bfa:
xor eax, eax
jmp short loc_771c05
loc_771bfe:
sbb eax, eax
sbb eax, -1
xor ebx, ebx
loc_771c05:
cmp eax, ebx
je short loc_771c15
add edx, 048h
inc edi
cmp edx, 05E8h
jb short loc_771bcf
loc_771c15:
cmp edi, 015h
mov esi, dword ptr [ebp - 0Ch]
je near ptr loc_771e76
mov ecx, dword ptr [esi + 038h]
lea eax, [edi + edi*8]
lea eax, [ecx + eax*2]
mov eax, dword ptr [eax*4 + unk_879458]
cmp eax, -1
je near ptr loc_771e76
cmp eax, ebx
jge short loc_771c67
cmp dword ptr [ebp - 4], -1
mov edx, dword ptr [ebp + 0Ch]
jne short loc_771c57
cmp edx, ebx
je near ptr loc_771e76
mov edx, dword ptr [edx + 018h]
mov dword ptr [ebp - 4], edx
jmp short loc_771c63
loc_771c57:
cmp edx, ebx
je short loc_771c63
mov edx, dword ptr [edx + 018h]
add dword ptr [ebp - 4], edx
xor ebx, ebx
loc_771c63:
neg eax
jmp short loc_771c70
loc_771c67:
cmp dword ptr [ebp + 0Ch], ebx
jne near ptr loc_771e76
loc_771c70:
cmp dword ptr [ebp - 4], -1
jne short loc_771c83
cmp eax, ebx
jne near ptr loc_771e76
mov dword ptr [ebp - 4], ebx
jmp short loc_771c98
loc_771c83:
mov edx, dword ptr [ebp + 0Ch]
cmp edx, ebx
je short loc_771c8f
cmp dword ptr [edx + 028h], ebx
jne short loc_771c98
loc_771c8f:
cmp dword ptr [ebp - 4], eax
jae near ptr loc_771e76
loc_771c98:
lea eax, [edi + edi*8]
shl eax, 3
mov edx, dword ptr [eax + unk_879454]
mov eax, dword ptr [eax + unk_879494]
push 2
mov dword ptr [ebp - 028h], eax
pop eax
cmp edx, eax
mov dword ptr [ebp - 8], edx
jne short loc_771d09
and dword ptr [ebp - 4], 01FFFh
cmp dword ptr [ebp - 4], 0800h
jae short loc_771ccc
mov dword ptr [ebp - 8], eax
jmp short loc_771d00
loc_771ccc:
cmp dword ptr [ebp - 4], 01000h
jae short loc_771cde
mov dword ptr [ebp - 8], 0Bh
jmp short loc_771d00
loc_771cde:
cmp dword ptr [ebp - 4], 01800h
jae short loc_771cf0
mov dword ptr [ebp - 8], 0Ch
jmp short loc_771d00
loc_771cf0:
cmp dword ptr [ebp - 4], 02000h
jae short loc_771d00
mov dword ptr [ebp - 8], 0Dh
loc_771d00:
and dword ptr [ebp - 4], 07FFh
jmp short loc_771d5a
loc_771d09:
cmp edx, -3
jne short loc_771d1a
mov dword ptr [ebp - 8], 4
loc_771d15:
mov dword ptr [ebp - 4], ebx
jmp short loc_771d5a
loc_771d1a:
cmp edx, -4
jne short loc_771d2b
mov dword ptr [ebp - 8], 4
mov dword ptr [ebp - 4], eax
jmp short loc_771d5a
loc_771d2b:
cmp edx, -5
jne short loc_771d39
mov dword ptr [ebp - 8], 4
jmp short loc_771d53
loc_771d39:
cmp edx, -6
jne short loc_771d47
mov dword ptr [ebp - 8], 011h
jmp short loc_771d15
loc_771d47:
cmp edx, -7
jne short loc_771d5a
mov dword ptr [ebp - 8], 011h
loc_771d53:
mov dword ptr [ebp - 4], 1
loc_771d5a:
cmp ecx, 6
mov dword ptr [ebp - 02Ch], ebx
jl short loc_771d6e
cmp ecx, 9
jg short loc_771d6e
mov dword ptr [ebp - 020h], 1
loc_771d6e:
cmp ecx, 4
jl short loc_771d78
cmp ecx, 5
jle short loc_771d82
loc_771d78:
cmp ecx, 0Dh
jl short loc_771d89
cmp ecx, 0Eh
jg short loc_771d89
loc_771d82:
mov dword ptr [ebp - 024h], 1
loc_771d89:
mov edx, dword ptr [ebp - 014h]
loc_771d8c:
cmp byte ptr [edx], bl
jne near ptr loc_771b2e
mov edi, dword ptr [ebp + 0Ch]
mov eax, dword ptr [ebp - 8]
jmp near ptr loc_771a8c
loc_771d9f:
cmp dword ptr [ebp - 020h], ebx
je near ptr loc_771e4b
push 5
mov edi, offset aBias
lea esi, [ebp - 03Ch]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_771dc3
mov eax, 02000000h
jmp near ptr loc_771e43
loc_771dc3:
push 4
mov edi, offset aBx2
lea esi, [ebp - 03Ch]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_771ddb
mov eax, 04000000h
jmp short loc_771e43
loc_771ddb:
push 3
mov edi, offset aX2
lea esi, [ebp - 03Ch]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_771df3
mov eax, 07000000h
jmp short loc_771e43
loc_771df3:
push 3
mov edi, offset aDz
lea esi, [ebp - 03Ch]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_771e0b
loc_771e04:
mov eax, 09000000h
jmp short loc_771e43
loc_771e0b:
push 3
mov edi, offset aDb
lea esi, [ebp - 03Ch]
pop ecx
xor eax, eax
repe cmpsb
je short loc_771e04
push 3
mov edi, offset aDw
lea esi, [ebp - 03Ch]
pop ecx
xor eax, eax
repe cmpsb
je short loc_771e3e
push 3
mov edi, offset aDa
lea esi, [ebp - 03Ch]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_771e4b
loc_771e3e:
mov eax, 0A000000h
loc_771e43:
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 020h], ebx
jmp short loc_771e6b
loc_771e4b:
cmp dword ptr [ebp - 024h], ebx
je short loc_771e73
push 4
mov edi, offset aAbs
lea esi, [ebp - 03Ch]
pop ecx
xor eax, eax
repe cmpsb
jne short loc_771e73
mov dword ptr [ebp - 010h], 0B000000h
mov dword ptr [ebp - 024h], ebx
loc_771e6b:
mov esi, dword ptr [ebp - 0Ch]
jmp near ptr loc_771d8c
loc_771e73:
mov esi, dword ptr [ebp - 0Ch]
loc_771e76:
mov ecx, dword ptr [esi + 078h]
cmp ecx, ebx
je short loc_771ec7
mov edi, dword ptr [ebp + 0Ch]
lea eax, [ebp - 4]
push eax
lea eax, [ebp - 010h]
push eax
lea eax, [ebp - 8]
push eax
push edi
push dword ptr [ebp - 018h]
push dword ptr [ebp + 8]
push dword ptr [esi + 07Ch]
push dword ptr [esi]
call near ptr ?GetRegisterInfo@CFragmentInfo@D3DXShader@@QAEJPAVCTErrors@2@PAVCFragmentConstants@2@PAUD3DXTOKEN@2@PBDPAVCNode@2@PAK55@Z
test eax, eax
jl near ptr loc_771afd
loc_771ea5:
push 02Ch
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_771f2e
push ebx
push dword ptr [ebp - 028h]
mov ecx, eax
push dword ptr [ebp - 4]
push dword ptr [ebp - 010h]
push dword ptr [ebp - 8]
call near ptr ??0CNodeAsmRegister@D3DXShader@@QAE@KKKHPAVCNode@1@@Z
jmp short loc_771f30
loc_771ec7:
mov ecx, dword ptr [ebp + 0Ch]
cmp ecx, ebx
je short loc_771f20
mov eax, dword ptr [ecx + 028h]
cmp eax, ebx
jne short loc_771ef7
push dword ptr [ecx + 018h]
push dword ptr [ebp - 018h]
push offset aInvalidRegis_0
push 07D5h
push dword ptr [ebp + 8]
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 018h
jmp near ptr loc_771afd
loc_771ef7:
cmp dword ptr [eax + 010h], -1
je near ptr loc_771afd
push dword ptr [ebp - 018h]
push offset aInvalidRegis_1
loc_771f09:
push 07D5h
push dword ptr [ebp + 8]
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 014h
jmp near ptr loc_771afd
loc_771f20:
push dword ptr [ebp - 018h]
push offset aInvalidRegis_2
jmp short loc_771f09
loc_771f2a:
xor eax, eax
jmp short loc_771f41
loc_771f2e:
xor eax, eax
loc_771f30:
cmp eax, ebx
je short loc_771f2a
cmp edi, ebx
je short loc_771f41
mov ecx, dword ptr [edi + 028h]
mov dword ptr [eax + 028h], ecx
mov dword ptr [edi + 028h], ebx
loc_771f41:
pop edi
pop esi
pop ebx
leave
ret 8
.text ends
end
