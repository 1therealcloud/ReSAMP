.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _RwFreeListDestroy:near
extern _TriStripBinEntryArrayCreate:near
extern _TriStripFollow:near
extern _TriStripMarkTriUsed:near
extern unk_c9b8c0:byte
public _TriStripStripTris
public loc_7597e9
public loc_759805
public loc_75981d
public loc_7598bb
public loc_759979
public loc_759982
public loc_75998f
public loc_759998
public loc_7599be
public loc_7599c0
public loc_7599d5
public loc_7599f4
public loc_7599f6
public loc_759a0b
public loc_759a0d
public loc_759a1e
public loc_759a22
public loc_759a3d
public loc_759a3f
public loc_759a57
public loc_759a59
public loc_759a72
public loc_759a74
public loc_759a86
public loc_759a88
public loc_759a99
public loc_759ab1
public loc_759ab3
public loc_759ac8
public loc_759aca
public loc_759ae7
public loc_759ae9
public loc_759aff
public loc_759b01
public loc_759b0f
public loc_759b13
public loc_759b25
public loc_759b27
public loc_759b39
public loc_759b3b
public loc_759b4d
public loc_759b4f
public loc_759b61
public loc_759b63
public loc_759b81
public loc_759b83
public loc_759b99
public loc_759b9b
public loc_759bb1
public loc_759bb3
public loc_759bd5
public loc_759be3
public loc_759bf5
public loc_759bf7
public loc_759c09
public loc_759c0b
public loc_759c21
public loc_759c23
public loc_759c39
public loc_759c3b
public loc_759c46
public loc_759c4a
public loc_759c5c
public loc_759c5e
public loc_759c89
public loc_759c8e
public loc_759c93
public loc_759c95
public loc_759ca0
public loc_759cbb
public loc_759cc9
public loc_759cd5
public loc_759cdd
public loc_759d7d
public loc_759d7f
public loc_759d94
public loc_759da6
public loc_759da8
public loc_759dbd
public loc_759dbf
public loc_759e2b
public loc_759e39
public loc_759e47
public loc_759e55
public loc_759e67
public loc_759ecb
public loc_759ef4
public loc_759f1b
public loc_759f84
public loc_759f88
public loc_759f9c
public loc_75a004
public loc_75a021
public loc_75a03c
public loc_75a060
.text segment byte public use32 'CODE'
_TriStripStripTris:
sub esp, 04Ch
mov eax, dword ptr [esp + 050h]
push ebx
push ebp
mov ebp, dword ptr [esp + 05Ch]
push esi
push edi
lea ecx, [esp + 040h]
push eax
lea edx, [esp + 048h]
push ecx
xor edi, edi
push edx
push ebp
mov dword ptr [esp + 050h], edi
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 030h], edi
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 05Ch], edi
mov dword ptr [esp + 060h], edi
mov dword ptr [esp + 064h], edi
mov dword ptr [esp + 068h], edi
mov dword ptr [esp + 054h], edi
mov dword ptr [esp + 058h], edi
call near ptr _TriStripBinEntryArrayCreate
mov esi, eax
add esp, 010h
xor eax, eax
cmp ebp, edi
mov dword ptr [esp + 038h], esi
jbe short loc_75981d
loc_7597e9:
mov ecx, dword ptr [esi + eax*4]
xor edx, edx
mov dl, byte ptr [ecx + 020h]
mov edx, dword ptr [esp + edx*4 + 04Ch]
mov dword ptr [ecx + 010h], edx
mov ecx, dword ptr [esi + eax*4]
mov edx, dword ptr [ecx + 010h]
cmp edx, edi
je short loc_759805
mov dword ptr [edx + 014h], ecx
loc_759805:
mov ecx, dword ptr [esi + eax*4]
xor edx, edx
inc eax
mov dl, byte ptr [ecx + 020h]
cmp eax, ebp
mov dword ptr [esp + edx*4 + 04Ch], ecx
mov ecx, dword ptr [esi + eax*4 - 4]
mov dword ptr [ecx + 014h], edi
jb short loc_7597e9
loc_75981d:
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
push 010502h
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0144h]
mov edx, dword ptr [esp + 06Ch]
mov ebx, eax
push 010502h
lea esi, [edx + edx*1 + 2]
mov dword ptr [ebx + 4], 0
mov dword ptr [ebx + 8], esi
mov eax, dword ptr ds:[_RwEngineInstance]
lea edi, [esi*4]
push edi
call dword ptr [eax + 0134h]
mov dword ptr [ebx], eax
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push 010502h
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0144h]
mov ebp, eax
push 010502h
push edi
mov dword ptr [esp + 038h], ebp
mov dword ptr [ebp + 8], esi
mov dword ptr [ebp + 4], 0
mov eax, dword ptr ds:[_RwEngineInstance]
call dword ptr [eax + 0134h]
mov dword ptr [ebp], eax
mov eax, dword ptr [esp + 084h]
add esp, 020h
test eax, eax
jbe near ptr loc_759f9c
mov eax, dword ptr [esp + 04Ch]
loc_7598bb:
mov ebp, dword ptr [esp + 06Ch]
xor ecx, ecx
neg ebp
sbb ebp, ebp
mov dword ptr [esp + 024h], ecx
and ebp, 0FFFFFFFDh
add ebp, 3
cmp eax, ecx
mov dword ptr [esp + 034h], ebp
je near ptr loc_759982
mov edi, dword ptr [eax]
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push 030502h
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
mov eax, dword ptr [esp + 070h]
push 030502h
push 0Ch
mov ecx, dword ptr [eax]
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [eax], esi
mov eax, 3
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], eax
mov edx, dword ptr ds:[_RwEngineInstance]
call dword ptr [edx + 0134h]
mov edx, dword ptr [esp + 070h]
lea ecx, [edi + edi*4]
mov dword ptr [esi], eax
add esp, 010h
lea ecx, [edx + ecx*4]
mov dx, word ptr [ecx]
mov word ptr [eax], dx
mov eax, dword ptr [esi]
mov dx, word ptr [ecx + 2]
mov word ptr [eax + 2], dx
mov eax, dword ptr [esi]
mov cx, word ptr [ecx + 4]
mov word ptr [eax + 4], cx
mov edx, dword ptr [esp + 04Ch]
mov eax, 1
mov dword ptr [edx + 018h], eax
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [ecx + 01Ch], eax
mov edx, dword ptr [esp + 04Ch]
mov eax, dword ptr [edx + 010h]
test eax, eax
mov dword ptr [esp + 04Ch], eax
je short loc_759979
mov dword ptr [eax + 014h], 0
mov eax, dword ptr [esp + 04Ch]
loc_759979:
inc dword ptr [esp + 014h]
jmp near ptr loc_759f88
loc_759982:
mov edx, dword ptr [esp + 050h]
mov eax, 1
cmp edx, ecx
jne short loc_759998
loc_75998f:
mov edx, dword ptr [esp + eax*4 + 050h]
inc eax
cmp edx, ecx
je short loc_75998f
loc_759998:
mov edi, dword ptr [esp + eax*4 + 04Ch]
lea eax, [esp + eax*4 + 04Ch]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [edi + 0Ch]
mov esi, dword ptr [eax + 4]
cmp esi, ecx
mov dword ptr [esp + 030h], esi
je short loc_7599be
cmp dword ptr [esi + 018h], ecx
jne short loc_7599be
mov edx, 1
jmp short loc_7599c0
loc_7599be:
xor edx, edx
loc_7599c0:
mov eax, dword ptr [eax + 8]
cmp eax, ecx
mov dword ptr [esp + 03Ch], eax
je short loc_7599d5
cmp dword ptr [eax + 018h], ecx
jne short loc_7599d5
mov ecx, 1
loc_7599d5:
add edx, ecx
cmp edx, 2
jl short loc_759a22
mov edx, dword ptr [edi + 8]
mov ecx, dword ptr [edx + 4]
test ecx, ecx
je short loc_7599f4
mov esi, dword ptr [ecx + 018h]
test esi, esi
jne short loc_7599f4
mov esi, 1
jmp short loc_7599f6
loc_7599f4:
xor esi, esi
loc_7599f6:
mov ecx, dword ptr [edx + 8]
test ecx, ecx
je short loc_759a0b
mov edx, dword ptr [ecx + 018h]
test edx, edx
jne short loc_759a0b
mov ecx, 1
jmp short loc_759a0d
loc_759a0b:
xor ecx, ecx
loc_759a0d:
add esi, ecx
cmp esi, 2
jl short loc_759a1e
mov eax, 1
jmp near ptr loc_759c4a
loc_759a1e:
mov esi, dword ptr [esp + 030h]
loc_759a22:
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [ecx + 4]
test edx, edx
mov dword ptr [esp + 028h], edx
je short loc_759a3d
cmp dword ptr [edx + 018h], 0
jne short loc_759a3d
mov edx, 1
jmp short loc_759a3f
loc_759a3d:
xor edx, edx
loc_759a3f:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
mov dword ptr [esp + 02Ch], ecx
je short loc_759a57
cmp dword ptr [ecx + 018h], 0
jne short loc_759a57
mov ecx, 1
jmp short loc_759a59
loc_759a57:
xor ecx, ecx
loc_759a59:
add edx, ecx
cmp edx, 2
jl short loc_759a99
test esi, esi
je short loc_759a72
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
jne short loc_759a72
mov edx, 1
jmp short loc_759a74
loc_759a72:
xor edx, edx
loc_759a74:
test eax, eax
je short loc_759a86
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_759a86
mov ecx, 1
jmp short loc_759a88
loc_759a86:
xor ecx, ecx
loc_759a88:
add edx, ecx
cmp edx, 2
jl short loc_759a99
mov eax, 2
jmp near ptr loc_759c4a
loc_759a99:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_759ab1
mov edx, dword ptr [eax + 018h]
test edx, edx
jne short loc_759ab1
mov edx, 1
jmp short loc_759ab3
loc_759ab1:
xor edx, edx
loc_759ab3:
mov ebp, dword ptr [ecx + 8]
test ebp, ebp
je short loc_759ac8
mov ecx, dword ptr [ebp + 018h]
test ecx, ecx
jne short loc_759ac8
mov ecx, 1
jmp short loc_759aca
loc_759ac8:
xor ecx, ecx
loc_759aca:
mov edi, dword ptr [esp + 028h]
add edx, ecx
cmp edx, 2
jl short loc_759b0f
test edi, edi
je short loc_759ae7
mov ecx, dword ptr [edi + 018h]
test ecx, ecx
jne short loc_759ae7
mov edx, 1
jmp short loc_759ae9
loc_759ae7:
xor edx, edx
loc_759ae9:
mov esi, dword ptr [esp + 02Ch]
test esi, esi
je short loc_759aff
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
jne short loc_759aff
mov ecx, 1
jmp short loc_759b01
loc_759aff:
xor ecx, ecx
loc_759b01:
add edx, ecx
cmp edx, 2
jl short loc_759b13
xor eax, eax
jmp near ptr loc_759c46
loc_759b0f:
mov esi, dword ptr [esp + 02Ch]
loc_759b13:
test edi, edi
je short loc_759b25
mov ecx, dword ptr [edi + 018h]
test ecx, ecx
jne short loc_759b25
mov edi, 1
jmp short loc_759b27
loc_759b25:
xor edi, edi
loc_759b27:
test esi, esi
je short loc_759b39
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
jne short loc_759b39
mov esi, 1
jmp short loc_759b3b
loc_759b39:
xor esi, esi
loc_759b3b:
test eax, eax
je short loc_759b4d
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_759b4d
mov edx, 1
jmp short loc_759b4f
loc_759b4d:
xor edx, edx
loc_759b4f:
test ebp, ebp
je short loc_759b61
mov ecx, dword ptr [ebp + 018h]
test ecx, ecx
jne short loc_759b61
mov ecx, 1
jmp short loc_759b63
loc_759b61:
xor ecx, ecx
loc_759b63:
add edx, ecx
add edi, esi
cmp edi, edx
jle short loc_759be3
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_759b81
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_759b81
mov esi, 1
jmp short loc_759b83
loc_759b81:
xor esi, esi
loc_759b83:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je short loc_759b99
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_759b99
mov edx, 1
jmp short loc_759b9b
loc_759b99:
xor edx, edx
loc_759b9b:
mov eax, dword ptr [esp + 030h]
test eax, eax
je short loc_759bb1
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_759bb1
mov ecx, 1
jmp short loc_759bb3
loc_759bb1:
xor ecx, ecx
loc_759bb3:
mov eax, dword ptr [esp + 03Ch]
test eax, eax
je short loc_759bd5
mov edi, dword ptr [eax + 018h]
test edi, edi
jne short loc_759bd5
mov eax, 1
add esi, edx
add ecx, eax
xor eax, eax
cmp esi, ecx
setg al
inc eax
jmp short loc_759c46
loc_759bd5:
xor eax, eax
add esi, edx
add ecx, eax
cmp esi, ecx
setg al
inc eax
jmp short loc_759c46
loc_759be3:
test eax, eax
je short loc_759bf5
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_759bf5
mov esi, 1
jmp short loc_759bf7
loc_759bf5:
xor esi, esi
loc_759bf7:
test ebp, ebp
je short loc_759c09
mov eax, dword ptr [ebp + 018h]
test eax, eax
jne short loc_759c09
mov edx, 1
jmp short loc_759c0b
loc_759c09:
xor edx, edx
loc_759c0b:
mov eax, dword ptr [esp + 030h]
test eax, eax
je short loc_759c21
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_759c21
mov ecx, 1
jmp short loc_759c23
loc_759c21:
xor ecx, ecx
loc_759c23:
mov eax, dword ptr [esp + 03Ch]
test eax, eax
je short loc_759c39
mov edi, dword ptr [eax + 018h]
test edi, edi
jne short loc_759c39
mov eax, 1
jmp short loc_759c3b
loc_759c39:
xor eax, eax
loc_759c3b:
add ecx, eax
add esi, edx
xor eax, eax
cmp esi, ecx
setle al
loc_759c46:
mov ebp, dword ptr [esp + 034h]
loc_759c4a:
mov ecx, dword ptr [esp + 014h]
mov edx, eax
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 03Ch], edx
mov dword ptr [esp + 034h], eax
loc_759c5c:
xor eax, eax
loc_759c5e:
mov ecx, dword ptr [esp + 038h]
inc eax
mov ecx, dword ptr [ecx + eax*4 - 4]
mov esi, dword ptr [ecx + 018h]
mov dword ptr [ecx + 01Ch], esi
mov ecx, dword ptr [esp + 064h]
cmp eax, ecx
jb short loc_759c5e
mov eax, ebp
inc ebp
sub eax, 0
je short loc_759c93
dec eax
je short loc_759c8e
dec eax
je short loc_759c89
mov esi, dword ptr [esp + 034h]
jmp short loc_759ca0
loc_759c89:
lea eax, [edx + 2]
jmp short loc_759c95
loc_759c8e:
lea eax, [edx + 1]
jmp short loc_759c95
loc_759c93:
mov eax, edx
loc_759c95:
mov ecx, 3
xor edx, edx
div ecx
mov esi, edx
loc_759ca0:
mov eax, esi
sub eax, 0
je short loc_759cc9
dec eax
je short loc_759cbb
dec eax
jne short loc_759cdd
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [edx]
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 0Ch]
jmp short loc_759cd5
loc_759cbb:
mov eax, dword ptr [esp + 01Ch]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax + 0Ch]
mov edx, dword ptr [eax + 8]
jmp short loc_759cd5
loc_759cc9:
mov eax, dword ptr [esp + 01Ch]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 4]
loc_759cd5:
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 010h], edx
loc_759cdd:
mov eax, dword ptr [esp + 01Ch]
mov edi, 3
push ebp
mov ecx, dword ptr [eax]
mov eax, dword ptr [ecx]
lea edx, [eax + eax*4]
mov eax, dword ptr [esp + 064h]
lea ecx, [eax + edx*4]
mov eax, esi
xor edx, edx
div edi
mov eax, dword ptr [ebx]
mov dx, word ptr [ecx + edx*2]
mov word ptr [eax], dx
lea eax, [esi + 1]
xor edx, edx
div edi
mov eax, dword ptr [ebx]
mov dx, word ptr [ecx + edx*2]
mov word ptr [eax + 2], dx
lea eax, [esi + 2]
xor edx, edx
div edi
mov eax, dword ptr [ebx]
mov cx, word ptr [ecx + edx*2]
lea edx, [esp + 050h]
mov word ptr [eax + 4], cx
mov eax, dword ptr [esp + 020h]
mov dword ptr [ebx + 4], edi
push edx
mov ecx, dword ptr [eax]
push ecx
call near ptr _TriStripMarkTriUsed
mov edx, dword ptr [esp + 06Ch]
mov ecx, dword ptr [esp + 02Ch]
push ebp
lea eax, [esp + 05Ch]
push edx
push eax
push ecx
push ebx
call near ptr _TriStripFollow
mov edx, dword ptr [esp + 050h]
add esp, 020h
cmp ebp, 4
lea edi, [eax + edx*1 + 1]
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], edi
mov eax, dword ptr [edx + 4]
jge short loc_759d94
test eax, eax
je short loc_759d7d
mov ecx, dword ptr [eax + 01Ch]
test ecx, ecx
jne short loc_759d7d
mov ecx, 1
jmp short loc_759d7f
loc_759d7d:
xor ecx, ecx
loc_759d7f:
mov eax, dword ptr [edx + 8]
test eax, eax
je short loc_759dbd
mov edx, dword ptr [eax + 01Ch]
test edx, edx
jne short loc_759dbd
mov eax, 1
jmp short loc_759dbf
loc_759d94:
test eax, eax
je short loc_759da6
mov ecx, dword ptr [eax + 018h]
test ecx, ecx
jne short loc_759da6
mov ecx, 1
jmp short loc_759da8
loc_759da6:
xor ecx, ecx
loc_759da8:
mov eax, dword ptr [edx + 8]
test eax, eax
je short loc_759dbd
mov edx, dword ptr [eax + 018h]
test edx, edx
jne short loc_759dbd
mov eax, 1
jmp short loc_759dbf
loc_759dbd:
xor eax, eax
loc_759dbf:
add ecx, eax
xor eax, eax
test ecx, ecx
setg al
test eax, eax
je short loc_759e47
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [ebx]
push ebp
mov edx, dword ptr [eax]
mov cx, word ptr [ecx + 2]
mov word ptr [edx], cx
mov edx, dword ptr [ebx]
mov ecx, dword ptr [eax]
mov dx, word ptr [edx]
mov word ptr [ecx + 2], dx
mov ecx, dword ptr [esp + 064h]
push ecx
mov ecx, dword ptr [esp + 018h]
lea edx, [esp + 054h]
mov dword ptr [eax + 4], 2
push edx
push ecx
push eax
call near ptr _TriStripFollow
mov edx, dword ptr [esp + 02Ch]
add edi, eax
add esp, 014h
mov dword ptr [esp + 014h], edi
mov eax, dword ptr [edx + 4]
test al, 1
je short loc_759e2b
mov ecx, edx
mov ecx, dword ptr [ecx]
mov dx, word ptr [ecx + eax*2 - 4]
mov word ptr [ecx + eax*2], dx
mov eax, dword ptr [esp + 018h]
inc dword ptr [eax + 4]
loc_759e2b:
cmp edi, dword ptr [esp + 024h]
jbe short loc_759e39
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 034h], esi
loc_759e39:
cmp ebp, 4
jge short loc_759e67
mov edx, dword ptr [esp + 03Ch]
jmp near ptr loc_759c5c
loc_759e47:
cmp edi, dword ptr [esp + 024h]
jbe short loc_759e55
mov dword ptr [esp + 024h], edi
mov dword ptr [esp + 034h], esi
loc_759e55:
cmp ebp, 4
jge near ptr loc_759f1b
mov edx, dword ptr [esp + 03Ch]
jmp near ptr loc_759c5c
loc_759e67:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push 030502h
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0144h]
mov esi, dword ptr [esp + 020h]
mov ebp, eax
mov eax, dword ptr [esp + 070h]
push 030502h
mov ecx, dword ptr [eax]
mov dword ptr [ebp + 0Ch], ecx
mov dword ptr [eax], ebp
mov edx, dword ptr [ebx + 4]
mov eax, dword ptr [esi + 4]
mov dword ptr [ebp + 4], 0
lea ecx, [edx + eax*1 - 2]
mov edx, ecx
mov dword ptr [ebp + 8], ecx
mov eax, dword ptr ds:[_RwEngineInstance]
shl edx, 2
push edx
call dword ptr [eax + 0134h]
mov dword ptr [ebp], eax
mov eax, dword ptr [esi + 4]
add esp, 010h
cmp eax, 2
jbe short loc_759ef4
loc_759ecb:
mov ecx, dword ptr [esi + 4]
mov edx, dword ptr [esi]
mov eax, dword ptr [ebp + 4]
mov edi, dword ptr [ebp]
mov cx, word ptr [edx + ecx*2 - 2]
mov word ptr [edi + eax*2], cx
mov edx, dword ptr [ebp + 4]
inc edx
mov dword ptr [ebp + 4], edx
mov ecx, dword ptr [esi + 4]
dec ecx
mov eax, ecx
mov dword ptr [esi + 4], ecx
cmp eax, 2
ja short loc_759ecb
loc_759ef4:
mov ecx, dword ptr [ebx + 4]
mov edx, dword ptr [ebp + 4]
mov eax, dword ptr [ebp]
mov esi, dword ptr [ebx]
shl ecx, 2
lea edi, [eax + edx*2]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 8]
mov dword ptr [ebp + 4], eax
jmp short loc_759f84
loc_759f1b:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push 030502h
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0144h]
mov esi, eax
mov eax, dword ptr [esp + 070h]
push 030502h
mov ecx, dword ptr [eax]
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [eax], esi
mov edx, dword ptr [ebx + 4]
mov dword ptr [esi + 8], edx
mov eax, dword ptr [ebx + 4]
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [ebx + 4]
mov edx, dword ptr ds:[_RwEngineInstance]
shl ecx, 2
push ecx
call dword ptr [edx + 0134h]
mov dword ptr [esi], eax
mov ecx, dword ptr [ebx + 4]
mov esi, dword ptr [ebx]
mov edi, eax
shl ecx, 2
mov eax, ecx
add esp, 010h
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_759f84:
mov eax, dword ptr [esp + 04Ch]
loc_759f88:
mov ecx, dword ptr [esp + 064h]
mov edx, dword ptr [esp + 014h]
cmp edx, ecx
jb near ptr loc_7598bb
mov ebp, dword ptr [esp + 018h]
loc_759f9c:
mov edx, dword ptr [ebp]
mov eax, dword ptr ds:[_RwEngineInstance]
mov edi, dword ptr [esp + 038h]
push edx
call dword ptr [eax + 0138h]
mov dword ptr [ebp], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9b8c0]
push ebp
mov edx, dword ptr [ecx + eax*1 + 4]
push edx
call dword ptr [eax + 0148h]
mov eax, dword ptr [ebx]
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
mov dword ptr [ebx], 0
mov eax, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c9b8c0]
push ebx
mov ecx, dword ptr [edx + eax*1 + 4]
push ecx
call dword ptr [eax + 0148h]
mov eax, dword ptr [esp + 058h]
add esp, 018h
test eax, eax
je short loc_75a021
loc_75a004:
mov esi, dword ptr [eax + 0Ch]
mov edx, dword ptr [esp + 048h]
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push edx
call dword ptr [eax + 0148h]
add esp, 8
mov eax, esi
test esi, esi
jne short loc_75a004
loc_75a021:
mov ecx, dword ptr [esp + 048h]
push ecx
call near ptr _RwFreeListDestroy
mov ebx, dword ptr [esp + 068h]
add esp, 4
xor esi, esi
test ebx, ebx
mov dword ptr [esp + 048h], esi
jbe short loc_75a060
loc_75a03c:
mov edx, dword ptr [edi + esi*4]
mov eax, dword ptr [esp + 044h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push edx
push eax
call dword ptr [ecx + 0148h]
add esp, 8
mov dword ptr [edi + esi*4], 0
inc esi
cmp esi, ebx
jb short loc_75a03c
loc_75a060:
mov edx, dword ptr [esp + 044h]
push edx
call near ptr _RwFreeListDestroy
mov eax, dword ptr ds:[_RwEngineInstance]
push edi
mov dword ptr [esp + 04Ch], 0
call dword ptr [eax + 0138h]
add esp, 8
mov eax, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 04Ch
ret
db 090h,090h
.text ends
end
