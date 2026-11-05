.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpD3D9WorldSectorGetUsageFlags:near
extern _RwD3D9CreateVertexBuffer:near
extern _RwD3D9CreateVertexDeclaration:near
extern _RwEngineInstance:byte
extern __rpD3D9VertexDeclarationInstColor:near
extern __rpD3D9VertexDeclarationInstTangent:near
extern __rpD3D9VertexDeclarationInstV2d:near
extern __rpD3D9VertexDeclarationInstV3d:near
extern __rpD3D9VertexDeclarationInstV3dComp:near
extern unk_c9bfec:byte
public _D3D9WorldSectorDefaultInstanceCallback
public loc_75e67a
public loc_75e684
public loc_75e6a1
public loc_75e6db
public loc_75e714
public loc_75e74e
public loc_75e77f
public loc_75e787
public loc_75e79a
public loc_75e7f3
public loc_75e804
public loc_75e8a0
public loc_75e8c2
public loc_75e8c6
public loc_75e90f
public loc_75e915
public loc_75e921
public loc_75e95a
public loc_75e993
public loc_75e9ab
public loc_75e9ae
public loc_75e9cf
.text segment byte public use32 'CODE'
_D3D9WorldSectorDefaultInstanceCallback:
sub esp, 0C0h
mov eax, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax + 4]
mov esi, dword ptr [esp + 0D0h]
push edi
push esi
mov ebp, dword ptr [ecx + 8]
call near ptr _RpD3D9WorldSectorGetUsageFlags
mov edi, dword ptr [esp + 0DCh]
xor edx, edx
mov dx, word ptr [esi + 082h]
mov dword ptr [esp + 018h], eax
mov ebx, ebp
add esp, 4
mov dword ptr [edi + 03Ch], edx
lea esi, [edi + 010h]
xor eax, eax
mov edx, 0Ch
and ebx, 010h
mov word ptr [esp + 030h], ax
mov word ptr [esp + 032h], ax
mov byte ptr [esp + 034h], 2
mov byte ptr [esp + 035h], al
mov byte ptr [esp + 036h], al
mov byte ptr [esp + 037h], al
mov ecx, 1
mov dword ptr [esi + 8], edx
mov word ptr [esi + 0Ch], 2
mov dword ptr [esp + 01Ch], ebx
je short loc_75e6a1
mov cl, byte ptr ds:[unk_c9bfec]
mov word ptr [esp + 038h], ax
test cl, cl
mov word ptr [esp + 03Ah], dx
jns short loc_75e67a
mov byte ptr [esp + 03Ch], 0Eh
mov edx, 010h
jmp short loc_75e684
loc_75e67a:
mov byte ptr [esp + 03Ch], 2
mov edx, 018h
loc_75e684:
mov dword ptr [esi + 8], edx
mov byte ptr [esp + 03Dh], 0
mov byte ptr [esp + 03Eh], 3
mov byte ptr [esp + 03Fh], 0
mov ecx, 2
mov word ptr [esi + 0Ch], 6
loc_75e6a1:
mov ebx, ebp
and ebx, 8
mov dword ptr [esp + 020h], ebx
je short loc_75e6db
mov ebx, dword ptr [esi + 8]
mov word ptr [esp + ecx*8 + 030h], ax
mov word ptr [esp + ecx*8 + 032h], dx
mov byte ptr [esp + ecx*8 + 034h], 4
mov byte ptr [esp + ecx*8 + 035h], 0
mov byte ptr [esp + ecx*8 + 036h], 0Ah
mov byte ptr [esp + ecx*8 + 037h], 0
add ebx, 4
inc ecx
add edx, 4
or byte ptr [esi + 0Ch], 8
mov dword ptr [esi + 8], ebx
loc_75e6db:
mov ebx, ebp
and ebx, 084h
mov dword ptr [esp + 028h], ebx
mov bl, 5
je short loc_75e714
add dword ptr [esi + 8], 8
mov word ptr [esp + ecx*8 + 030h], ax
mov word ptr [esp + ecx*8 + 032h], dx
mov byte ptr [esp + ecx*8 + 034h], 1
mov byte ptr [esp + ecx*8 + 035h], 0
mov byte ptr [esp + ecx*8 + 036h], bl
mov byte ptr [esp + ecx*8 + 037h], 0
inc ecx
add edx, 8
or byte ptr [esi + 0Ch], 010h
loc_75e714:
and ebp, 080h
mov dword ptr [esp + 024h], ebp
je short loc_75e74e
mov ebp, dword ptr [esi + 8]
mov word ptr [esp + ecx*8 + 030h], ax
mov word ptr [esp + ecx*8 + 032h], dx
mov byte ptr [esp + ecx*8 + 034h], 1
mov byte ptr [esp + ecx*8 + 035h], 0
mov byte ptr [esp + ecx*8 + 036h], bl
mov byte ptr [esp + ecx*8 + 037h], 1
add ebp, 8
inc ecx
add edx, 8
or byte ptr [esi + 0Ch], 020h
mov dword ptr [esi + 8], ebp
loc_75e74e:
mov ebx, dword ptr [esp + 014h]
and ebx, 010000h
mov dword ptr [esp + 02Ch], ebx
je short loc_75e79a
mov word ptr [esp + ecx*8 + 032h], dx
mov dl, byte ptr ds:[unk_c9bfec]
test dl, dl
mov edx, dword ptr [esi + 8]
mov word ptr [esp + ecx*8 + 030h], ax
jns short loc_75e77f
mov byte ptr [esp + ecx*8 + 034h], 0Eh
add edx, 4
jmp short loc_75e787
loc_75e77f:
mov byte ptr [esp + ecx*8 + 034h], 2
add edx, 0Ch
loc_75e787:
mov byte ptr [esp + ecx*8 + 035h], 0
mov byte ptr [esp + ecx*8 + 036h], 6
mov byte ptr [esp + ecx*8 + 037h], 0
mov dword ptr [esi + 8], edx
inc ecx
loc_75e79a:
mov word ptr [esp + ecx*8 + 032h], ax
mov word ptr [esp + ecx*8 + 030h], 0FFh
mov byte ptr [esp + ecx*8 + 034h], 011h
mov byte ptr [esp + ecx*8 + 035h], 0
mov byte ptr [esp + ecx*8 + 036h], 0
mov byte ptr [esp + ecx*8 + 037h], 0
lea eax, [edi + 034h]
lea ecx, [esp + 030h]
push eax
push ecx
call near ptr _RwD3D9CreateVertexDeclaration
mov eax, dword ptr [esi + 8]
mov ebp, dword ptr [edi + 03Ch]
imul ebp, eax
lea ebx, [esi + 4]
mov byte ptr [esi + 0Eh], 1
push ebx
push esi
push ebp
push eax
call near ptr _RwD3D9CreateVertexBuffer
add esp, 018h
test eax, eax
jne short loc_75e7f3
pop edi
pop esi
pop ebp
pop ebx
add esp, 0C0h
ret
loc_75e7f3:
mov edx, dword ptr [edi + 4]
mov dword ptr [edi + 030h], 0
mov dword ptr [esp + 014h], edx
lea ecx, [edi + 054h]
loc_75e804:
mov eax, dword ptr [ebx]
xor edx, edx
div dword ptr [esi + 8]
mov edx, dword ptr [ecx - 010h]
add ecx, 024h
add eax, edx
mov dword ptr [ecx - 024h], eax
mov eax, dword ptr [esp + 014h]
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_75e804
mov eax, dword ptr [esi]
lea edx, [esp + 018h]
push 0
push edx
mov edx, dword ptr [ebx]
mov ecx, dword ptr [eax]
push ebp
push edx
push eax
call dword ptr [ecx + 02Ch]
mov ebx, dword ptr [esp + 0D4h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [edi + 03Ch]
push ecx
mov eax, dword ptr [ebx + 8]
mov ecx, dword ptr [esp + 038h]
push edx
push eax
mov eax, dword ptr [esp + 024h]
and ecx, 0FFh
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationInstV3d
mov ebp, eax
mov eax, dword ptr [esp + 030h]
add esp, 014h
mov dword ptr [esp + 010h], 1
test eax, eax
je short loc_75e8a0
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [edi + 03Ch]
mov eax, dword ptr [ebx + 0Ch]
push edx
mov edx, dword ptr [esp + 01Ch]
push ecx
push eax
mov eax, dword ptr [esp + 048h]
add edx, ebp
and eax, 0FFh
push edx
push eax
call near ptr __rpD3D9VertexDeclarationInstV3dComp
add esp, 014h
add ebp, eax
mov dword ptr [esp + 010h], 2
loc_75e8a0:
mov eax, dword ptr [esp + 020h]
test eax, eax
je short loc_75e90f
mov ecx, dword ptr [ebx + 030h]
mov edx, dword ptr [edi + 4]
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esi + 8]
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 014h], edx
lea ebx, [edi + 044h]
jmp short loc_75e8c6
loc_75e8c2:
mov ecx, dword ptr [esp + 020h]
loc_75e8c6:
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [ebx]
push ecx
push edx
mov edx, dword ptr [esp + 024h]
lea edx, [edx + eax*4]
imul eax, ecx
mov ecx, dword ptr [esp + 020h]
push edx
add eax, ecx
add eax, ebp
push eax
call near ptr __rpD3D9VertexDeclarationInstColor
mov dword ptr [ebx + 8], eax
mov eax, dword ptr [esp + 024h]
add esp, 010h
add ebx, 024h
dec eax
mov dword ptr [esp + 014h], eax
jne short loc_75e8c2
mov ecx, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 0D4h]
inc ecx
add ebp, 4
mov dword ptr [esp + 010h], ecx
jmp short loc_75e921
loc_75e90f:
mov ecx, dword ptr [edi + 4]
lea eax, [edi + 04Ch]
loc_75e915:
mov dword ptr [eax], 0
add eax, 024h
dec ecx
jne short loc_75e915
loc_75e921:
mov eax, dword ptr [esp + 028h]
test eax, eax
je short loc_75e95a
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [edi + 03Ch]
mov eax, dword ptr [ebx + 010h]
push ecx
push edx
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
add eax, ebp
mov cl, byte ptr [esp + edx*8 + 040h]
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationInstV2d
add ebp, eax
mov eax, dword ptr [esp + 024h]
add esp, 014h
inc eax
mov dword ptr [esp + 010h], eax
loc_75e95a:
mov eax, dword ptr [esp + 024h]
test eax, eax
je short loc_75e993
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [edi + 03Ch]
mov eax, dword ptr [ebx + 014h]
push ecx
push edx
mov edx, dword ptr [esp + 018h]
push eax
mov eax, dword ptr [esp + 024h]
xor ecx, ecx
add eax, ebp
mov cl, byte ptr [esp + edx*8 + 040h]
push eax
push ecx
call near ptr __rpD3D9VertexDeclarationInstV2d
add ebp, eax
mov eax, dword ptr [esp + 024h]
add esp, 014h
inc eax
mov dword ptr [esp + 010h], eax
loc_75e993:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je short loc_75e9cf
mov ecx, dword ptr [esp + 024h]
mov eax, dword ptr [ebx + 8]
test ecx, ecx
je short loc_75e9ab
mov ebx, dword ptr [ebx + 014h]
jmp short loc_75e9ae
loc_75e9ab:
mov ebx, dword ptr [ebx + 010h]
loc_75e9ae:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esp + 018h]
push ecx
mov ecx, dword ptr [esp + 014h]
push edi
push ebx
push eax
xor eax, eax
mov al, byte ptr [esp + ecx*8 + 044h]
add edx, ebp
push edx
push eax
call near ptr __rpD3D9VertexDeclarationInstTangent
add esp, 018h
loc_75e9cf:
mov esi, dword ptr [esi]
push esi
mov edx, dword ptr [esi]
call dword ptr [edx + 030h]
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 0C0h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
