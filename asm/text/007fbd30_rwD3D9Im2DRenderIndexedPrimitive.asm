.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DynamicVertexBufferLock:near
extern __RwD3DDevice:byte
extern __rwD3D9SetIndices:near
extern _rxD3D9Im2DRenderFlush:near
extern unk_884888:byte
extern unk_c980e0:byte
extern unk_c980e4:byte
extern unk_c980e8:byte
extern unk_c980ec:byte
extern unk_c980f0:byte
extern unk_c9bcc0:byte
public __rwD3D9Im2DRenderIndexedPrimitive
public loc_7fbd5c
public loc_7fbd69
public loc_7fbd72
public loc_7fbd86
public loc_7fbd8f
public loc_7fbd98
public loc_7fbd9c
public loc_7fbdec
public loc_7fbe1e
public loc_7fbe38
public loc_7fbe5d
public loc_7fbe92
public loc_7fbebd
public loc_7fbf30
public loc_7fbf32
public loc_7fbf87
public loc_7fbfc6
public loc_7fbff8
public loc_7fc012
public loc_7fc050
public loc_7fc080
public loc_7fc084
public loc_7fc0de
public loc_7fc135
public loc_7fc149
public loc_7fc1ba
public loc_7fc1d9
public loc_7fc1e4
.text segment byte public use32 'CODE'
__rwD3D9Im2DRenderIndexedPrimitive:
sub esp, 8
mov eax, dword ptr ds:[unk_c9bcc0]
mov ecx, dword ptr [esp + 0Ch]
push ebx
push ebp
push esi
push edi
mov ebx, dword ptr [esp + 02Ch]
xor edi, edi
mov dword ptr [esp + 010h], edi
mov esi, dword ptr [eax + 060h]
lea eax, [ecx - 1]
cmp eax, 4
db 077h,043h ; ja 0x7fbd98
db 0FFh,024h,085h,0E4h,0C1h,07Fh,00h ; jmp dword ptr [eax*4 + 0x7fc1e4]
loc_7fbd5c:
mov eax, ebx
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 02Ch], eax
jmp short loc_7fbd9c
loc_7fbd69:
lea edx, [ebx - 1]
mov dword ptr [esp + 02Ch], edx
jmp short loc_7fbd9c
loc_7fbd72:
mov eax, 055555556h
imul ebx
mov eax, edx
shr eax, 01Fh
add edx, eax
mov dword ptr [esp + 02Ch], edx
jmp short loc_7fbd9c
loc_7fbd86:
lea ecx, [ebx - 2]
mov dword ptr [esp + 02Ch], ecx
jmp short loc_7fbd9c
loc_7fbd8f:
lea edx, [ebx - 2]
mov dword ptr [esp + 02Ch], edx
jmp short loc_7fbd9c
loc_7fbd98:
mov dword ptr [esp + 02Ch], edi
loc_7fbd9c:
mov ebp, dword ptr [esp + 024h]
mov eax, dword ptr ds:[unk_c980e0]
cmp ebx, ebp
jg near ptr loc_7fbf87
cmp eax, edi
je short loc_7fbe1e
mov eax, dword ptr ds:[unk_c980e4]
lea ecx, [eax + ebx*1]
cmp ecx, 02492h
jbe short loc_7fbdec
mov eax, dword ptr ds:[unk_c980e8]
lea ecx, [esp + 010h]
push 02800h
push ecx
lea ecx, [ebx*8]
mov dword ptr ds:[unk_c980e4], edi
mov edx, dword ptr [eax]
sub ecx, ebx
shl ecx, 2
push ecx
push edi
push eax
call dword ptr [edx + 02Ch]
jmp short loc_7fbe38
loc_7fbdec:
lea ebp, [esp + 010h]
push 01800h
push ebp
lea ebp, [ebx*8]
mov ecx, dword ptr ds:[unk_c980e8]
sub ebp, ebx
shl ebp, 2
mov edx, dword ptr [ecx]
push ebp
lea ebp, [eax*8]
sub ebp, eax
shl ebp, 2
push ebp
push ecx
call dword ptr [edx + 02Ch]
jmp short loc_7fbe38
loc_7fbe1e:
lea eax, [esp + 010h]
push offset unk_c980e4
push eax
push offset unk_c980e8
push ebx
push 01Ch
call near ptr _RwD3D9DynamicVertexBufferLock
add esp, 014h
loc_7fbe38:
cmp dword ptr [esp + 010h], edi
je near ptr loc_7fc1d9
mov ax, word ptr [esi + 01Ch]
cmp ax, di
jne short loc_7fbe92
cmp word ptr [esi + 01Eh], di
jne short loc_7fbe92
xor edx, edx
cmp ebx, edi
jle near ptr loc_7fbf32
xor ebp, ebp
loc_7fbe5d:
mov ecx, dword ptr [esp + 028h]
xor eax, eax
mov ax, word ptr [ecx + edx*2]
lea ecx, [eax*8]
sub ecx, eax
mov eax, dword ptr [esp + 020h]
inc edx
lea esi, [eax + ecx*4]
mov ecx, dword ptr [esp + 010h]
lea edi, [ecx + ebp*1]
mov ecx, 7
add ebp, 01Ch
cmp edx, ebx
rep movsd
jl short loc_7fbe5d
jmp near ptr loc_7fbf30
loc_7fbe92:
movsx edx, ax
movsx eax, word ptr [esi + 01Eh]
mov dword ptr [esp + 024h], edx
xor edx, edx
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], eax
cmp ebx, edi
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
jle short loc_7fbf32
mov esi, dword ptr [esp + 028h]
xor ecx, ecx
loc_7fbebd:
xor eax, eax
add ecx, 01Ch
mov ax, word ptr [esi + edx*2]
fld dword ptr [esp + 014h]
lea edi, [eax*8]
sub edi, eax
mov eax, dword ptr [esp + 020h]
inc edx
fadd dword ptr [eax + edi*4]
lea eax, [eax + edi*4]
mov edi, dword ptr [esp + 010h]
cmp edx, ebx
fstp dword ptr [ecx + edi*1 - 01Ch]
fld dword ptr [esp + 024h]
fadd dword ptr [eax + 4]
mov edi, dword ptr [esp + 010h]
fstp dword ptr [ecx + edi*1 - 018h]
mov ebp, dword ptr [esp + 010h]
mov edi, dword ptr [eax + 8]
mov dword ptr [ecx + ebp*1 - 014h], edi
mov ebp, dword ptr [esp + 010h]
mov edi, dword ptr [eax + 0Ch]
mov dword ptr [ecx + ebp*1 - 010h], edi
mov ebp, dword ptr [esp + 010h]
mov edi, dword ptr [eax + 010h]
mov dword ptr [ecx + ebp*1 - 0Ch], edi
mov ebp, dword ptr [esp + 010h]
mov edi, dword ptr [eax + 014h]
mov dword ptr [ecx + ebp*1 - 8], edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [eax + 018h]
mov dword ptr [ecx + edi*1 - 4], eax
jl short loc_7fbebd
loc_7fbf30:
xor edi, edi
loc_7fbf32:
mov eax, dword ptr ds:[unk_c980e8]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
call near ptr _rxD3D9Im2DRenderFlush
mov ecx, dword ptr [esp + 02Ch]
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov ecx, dword ptr ds:[unk_c980e4]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [esp + 024h]
mov ecx, dword ptr [ecx*4 + unk_884888]
push ecx
push eax
call dword ptr [edx + 0144h]
mov edx, dword ptr ds:[unk_c980e4]
add edx, ebx
mov dword ptr ds:[unk_c980e4], edx
xor edx, edx
cmp eax, edi
pop edi
setge dl
pop esi
pop ebp
mov eax, edx
pop ebx
add esp, 8
ret
loc_7fbf87:
cmp eax, edi
je short loc_7fbff8
mov eax, dword ptr ds:[unk_c980e4]
lea ecx, [eax + ebp*1]
cmp ecx, 02492h
jbe short loc_7fbfc6
mov eax, dword ptr ds:[unk_c980e8]
lea ecx, [esp + 010h]
push 02800h
push ecx
lea ecx, [ebp*8]
mov dword ptr ds:[unk_c980e4], edi
mov edx, dword ptr [eax]
sub ecx, ebp
shl ecx, 2
push ecx
push edi
push eax
call dword ptr [edx + 02Ch]
jmp short loc_7fc012
loc_7fbfc6:
lea edi, [esp + 010h]
push 01800h
push edi
lea edi, [ebp*8]
mov ecx, dword ptr ds:[unk_c980e8]
sub edi, ebp
shl edi, 2
mov edx, dword ptr [ecx]
push edi
lea edi, [eax*8]
sub edi, eax
shl edi, 2
push edi
push ecx
call dword ptr [edx + 02Ch]
jmp short loc_7fc012
loc_7fbff8:
lea eax, [esp + 010h]
push offset unk_c980e4
push eax
push offset unk_c980e8
push ebp
push 01Ch
call near ptr _RwD3D9DynamicVertexBufferLock
add esp, 014h
loc_7fc012:
mov edi, dword ptr [esp + 010h]
test edi, edi
je near ptr loc_7fc1d9
mov ax, word ptr [esi + 01Ch]
test ax, ax
jne short loc_7fc050
cmp word ptr [esi + 01Eh], ax
jne short loc_7fc050
lea ecx, [ebp*8]
mov esi, dword ptr [esp + 020h]
sub ecx, ebp
shl ecx, 2
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
jmp near ptr loc_7fc0de
loc_7fc050:
movsx ecx, word ptr [esi + 01Eh]
movsx eax, ax
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], ecx
test ebp, ebp
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
jle short loc_7fc0de
mov edx, dword ptr [esp + 020h]
xor eax, eax
lea ecx, [edx + 8]
mov edx, ebp
jmp short loc_7fc084
loc_7fc080:
mov edi, dword ptr [esp + 010h]
loc_7fc084:
fld dword ptr [esp + 014h]
fadd dword ptr [ecx - 8]
add eax, 01Ch
add ecx, 01Ch
dec edx
fstp dword ptr [eax + edi*1 - 01Ch]
fld dword ptr [esp + 024h]
fadd dword ptr [ecx - 020h]
mov esi, dword ptr [esp + 010h]
fstp dword ptr [eax + esi*1 - 018h]
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [ecx - 01Ch]
mov dword ptr [eax + edi*1 - 014h], esi
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [ecx - 018h]
mov dword ptr [eax + edi*1 - 010h], esi
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [ecx - 014h]
mov dword ptr [eax + edi*1 - 0Ch], esi
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [ecx - 010h]
mov dword ptr [eax + edi*1 - 8], esi
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [ecx - 0Ch]
mov dword ptr [eax + edi*1 - 4], esi
jne short loc_7fc080
loc_7fc0de:
mov eax, dword ptr ds:[unk_c980e8]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
mov eax, dword ptr ds:[unk_c980f0]
test eax, eax
je near ptr loc_7fc1d9
cmp ebx, 02710h
jg near ptr loc_7fc1d9
mov ecx, dword ptr ds:[unk_c980ec]
lea esi, [ebx + ebx*1]
lea edx, [ecx + ebx*1]
cmp edx, 02710h
jbe short loc_7fc135
lea edx, [esp + 010h]
push 02800h
push edx
mov dword ptr ds:[unk_c980ec], 0
mov ecx, dword ptr [eax]
push esi
push 0
push eax
call dword ptr [ecx + 02Ch]
jmp short loc_7fc149
loc_7fc135:
mov edx, dword ptr [eax]
lea edi, [esp + 010h]
push 01800h
push edi
add ecx, ecx
push esi
push ecx
push eax
call dword ptr [edx + 02Ch]
loc_7fc149:
test eax, eax
jl short loc_7fc1ba
mov edi, dword ptr [esp + 010h]
mov ecx, esi
mov esi, dword ptr [esp + 028h]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov eax, dword ptr ds:[unk_c980f0]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
call near ptr _rxD3D9Im2DRenderFlush
mov edx, dword ptr ds:[unk_c980f0]
push edx
call near ptr __rwD3D9SetIndices
mov edx, dword ptr [esp + 030h]
add esp, 4
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr ds:[unk_c980ec]
push edx
mov edx, dword ptr ds:[unk_c980e4]
mov ecx, dword ptr [eax]
push ebp
push 0
push edx
mov edx, dword ptr [esp + 030h]
mov edx, dword ptr [edx*4 + unk_884888]
push edx
push eax
call dword ptr [ecx + 0148h]
add dword ptr ds:[unk_c980ec], ebx
loc_7fc1ba:
mov esi, dword ptr ds:[unk_c980e4]
xor ecx, ecx
add esi, ebp
pop edi
test eax, eax
mov dword ptr ds:[unk_c980e4], esi
pop esi
setge cl
pop ebp
mov eax, ecx
pop ebx
add esp, 8
ret
loc_7fc1d9:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
db 090h
loc_7fc1e4:
dd offset loc_7fbd5c
db 069h,0BDh,07Fh,00h,072h,0BDh,07Fh,00h,086h,0BDh,07Fh,00h,08Fh,0BDh,07Fh,00h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
