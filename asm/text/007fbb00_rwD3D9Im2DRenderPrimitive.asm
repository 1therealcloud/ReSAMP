.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DynamicVertexBufferLock:near
extern _RwRasterGetCurrentContext:near
extern __RwD3DDevice:byte
extern _rxD3D9Im2DRenderFlush:near
extern unk_884888:byte
extern unk_c980e0:byte
extern unk_c980e4:byte
extern unk_c980e8:byte
extern unk_c9bcc0:byte
public __rwD3D9Im2DRenderPrimitive
public loc_7fbb1b
public loc_7fbb22
public loc_7fbb37
public loc_7fbb42
public loc_7fbb47
public loc_7fbb59
public loc_7fbb5e
public loc_7fbb60
public loc_7fbba3
public loc_7fbbd5
public loc_7fbbef
public loc_7fbc2d
public loc_7fbc5d
public loc_7fbc61
public loc_7fbcbb
public loc_7fbd0c
public loc_7fbd18
.text segment byte public use32 'CODE'
__rwD3D9Im2DRenderPrimitive:
sub esp, 8
mov eax, dword ptr ds:[unk_c9bcc0]
push ebx
push ebp
push esi
push edi
xor edi, edi
cmp eax, edi
mov dword ptr [esp + 010h], edi
je short loc_7fbb1b
mov esi, dword ptr [eax + 060h]
jmp short loc_7fbb22
loc_7fbb1b:
call near ptr _RwRasterGetCurrentContext
mov esi, eax
loc_7fbb22:
mov eax, dword ptr [esp + 01Ch]
mov ebx, dword ptr [esp + 024h]
dec eax
cmp eax, 4
db 077h,02Eh ; ja 0x7fbb5e
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7fbd18]
dd offset loc_7fbd18
loc_7fbb37:
mov eax, ebx
cdq
sub eax, edx
mov ebp, eax
sar ebp, 1
jmp short loc_7fbb60
loc_7fbb42:
lea ebp, [ebx - 1]
jmp short loc_7fbb60
loc_7fbb47:
mov eax, 055555556h
imul ebx
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov ebp, edx
jmp short loc_7fbb60
loc_7fbb59:
lea ebp, [ebx - 2]
jmp short loc_7fbb60
loc_7fbb5e:
xor ebp, ebp
loc_7fbb60:
cmp dword ptr ds:[unk_c980e0], edi
je short loc_7fbbd5
mov eax, dword ptr ds:[unk_c980e4]
lea edx, [eax + ebx*1]
cmp edx, 02492h
jbe short loc_7fbba3
mov eax, dword ptr ds:[unk_c980e8]
lea edx, [esp + 010h]
push 02800h
push edx
lea edx, [ebx*8]
mov dword ptr ds:[unk_c980e4], edi
mov ecx, dword ptr [eax]
sub edx, ebx
shl edx, 2
push edx
push edi
push eax
call dword ptr [ecx + 02Ch]
jmp short loc_7fbbef
loc_7fbba3:
lea edi, [esp + 010h]
push 01800h
push edi
lea edi, [ebx*8]
mov ecx, dword ptr ds:[unk_c980e8]
sub edi, ebx
shl edi, 2
mov edx, dword ptr [ecx]
push edi
lea edi, [eax*8]
sub edi, eax
shl edi, 2
push edi
push ecx
call dword ptr [edx + 02Ch]
jmp short loc_7fbbef
loc_7fbbd5:
lea eax, [esp + 010h]
push offset unk_c980e4
push eax
push offset unk_c980e8
push ebx
push 01Ch
call near ptr _RwD3D9DynamicVertexBufferLock
add esp, 014h
loc_7fbbef:
mov edi, dword ptr [esp + 010h]
test edi, edi
je near ptr loc_7fbd0c
mov ax, word ptr [esi + 01Ch]
test ax, ax
jne short loc_7fbc2d
cmp word ptr [esi + 01Eh], ax
jne short loc_7fbc2d
lea ecx, [ebx*8]
mov esi, dword ptr [esp + 020h]
sub ecx, ebx
shl ecx, 2
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
jmp near ptr loc_7fbcbb
loc_7fbc2d:
movsx ecx, word ptr [esi + 01Eh]
movsx eax, ax
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
mov dword ptr [esp + 024h], ecx
test ebx, ebx
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 024h]
fstp dword ptr [esp + 024h]
jle short loc_7fbcbb
mov edx, dword ptr [esp + 020h]
xor eax, eax
lea ecx, [edx + 8]
mov edx, ebx
jmp short loc_7fbc61
loc_7fbc5d:
mov edi, dword ptr [esp + 010h]
loc_7fbc61:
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
jne short loc_7fbc5d
loc_7fbcbb:
mov eax, dword ptr ds:[unk_c980e8]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 030h]
call near ptr _rxD3D9Im2DRenderFlush
mov ecx, dword ptr ds:[unk_c980e4]
mov eax, dword ptr ds:[__RwD3DDevice]
push ebp
push ecx
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx*4 + unk_884888]
push ecx
push eax
call dword ptr [edx + 0144h]
mov edx, dword ptr ds:[unk_c980e4]
pop edi
add edx, ebx
pop esi
mov dword ptr ds:[unk_c980e4], edx
xor edx, edx
test eax, eax
setge dl
pop ebp
mov eax, edx
pop ebx
add esp, 8
ret
loc_7fbd0c:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
mov edi, edi
loc_7fbd18:
dd offset loc_7fbb37
dd offset loc_7fbb42
dd offset loc_7fbb47
dd offset loc_7fbb59
dd offset loc_7fbb59
nop
nop
nop
nop
.text ends
end
