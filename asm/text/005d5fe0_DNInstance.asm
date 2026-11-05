.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9CreateVertexBuffer:near
extern _RwD3D9CreateVertexDeclaration:near
extern _RwD3D9DestroyVertexBuffer:near
extern _ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE:byte
extern __rpD3D9VertexDeclarationInstColor:near
extern __rpD3D9VertexDeclarationInstV2d:near
extern __rpD3D9VertexDeclarationInstV3d:near
public DNInstance_
public loc_5d6052
public loc_5d60bf
public loc_5d60f2
public loc_5d6122
public loc_5d6171
public loc_5d617b
public loc_5d6190
public loc_5d61a8
public loc_5d61ac
public loc_5d61e3
public loc_5d61fc
public loc_5d621f
public loc_5d623a
public loc_5d6260
public loc_5d626c
public loc_5d626f
public loc_5d629b
public loc_5d62b0
public loc_5d62bd
public loc_5d62c0
public loc_5d62ec
public loc_5d6302
public loc_5d630f
public loc_5d6312
public loc_5d633e
public loc_5d6350
public loc_5d635d
public loc_5d6360
public loc_5d6382
public loc_5d63bd
public loc_5d63cd
.text segment byte public use32 'CODE'
DNInstance_:
sub esp, 038h
mov eax, dword ptr [esp + 03Ch]
push ebx
push ebp
mov ebp, dword ptr [esp + 048h]
push esi
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [esi + 05Ch]
test al, 084h
setne byte ptr [esp + 048h]
mov dword ptr [esp + 018h], ecx
mov ecx, eax
shr eax, 3
and al, 1
shr ecx, 4
mov byte ptr [esp + 0Fh], al
mov eax, dword ptr [esp + 050h]
and cl, 1
xor ebx, ebx
cmp eax, ebx
push edi
mov dword ptr [esp + 018h], esi
mov byte ptr [esp + 012h], cl
jne near ptr loc_5d61e3
mov eax, dword ptr [esi + 014h]
lea esi, [ebp + 010h]
mov dword ptr [ebp + 03Ch], eax
mov ecx, dword ptr [esi]
cmp ecx, ebx
je short loc_5d6052
mov edi, dword ptr [esi + 4]
mov edx, dword ptr [esi + 8]
push edi
push ecx
mov ecx, edx
imul ecx, eax
push ecx
push edx
call near ptr _RwD3D9DestroyVertexBuffer
add esp, 010h
mov dword ptr [esi], ebx
loc_5d6052:
cmp byte ptr [esp + 04Ch], bl
lea edi, [esi + 4]
mov ecx, 0Ch
mov dword ptr [edi], ebx
mov byte ptr [esi + 0Eh], bl
mov byte ptr [esi + 0Fh], bl
mov word ptr [esp + 020h], bx
mov word ptr [esp + 022h], bx
mov byte ptr [esp + 024h], 2
mov byte ptr [esp + 025h], bl
mov byte ptr [esp + 026h], bl
mov byte ptr [esp + 027h], bl
mov eax, 1
mov dword ptr [esi + 8], ecx
mov word ptr [esi + 0Ch], 2
je short loc_5d60bf
mov word ptr [esp + 02Ah], cx
mov ecx, 014h
mov byte ptr [esp + 02Ch], al
mov word ptr [esp + 028h], bx
mov byte ptr [esp + 02Dh], bl
mov byte ptr [esp + 02Eh], 5
mov byte ptr [esp + 02Fh], bl
mov eax, 2
mov dword ptr [esi + 8], ecx
mov word ptr [esi + 0Ch], 012h
loc_5d60bf:
cmp byte ptr [esp + 012h], bl
je short loc_5d60f2
mov edx, dword ptr [esi + 8]
mov word ptr [esp + eax*8 + 022h], cx
add edx, 0Ch
mov word ptr [esp + eax*8 + 020h], bx
mov byte ptr [esp + eax*8 + 024h], 2
mov byte ptr [esp + eax*8 + 025h], bl
mov byte ptr [esp + eax*8 + 026h], 3
mov byte ptr [esp + eax*8 + 027h], bl
inc eax
add ecx, 0Ch
or byte ptr [esi + 0Ch], 4
mov dword ptr [esi + 8], edx
loc_5d60f2:
cmp byte ptr [esp + 013h], bl
je short loc_5d6122
mov edx, dword ptr [esi + 8]
add edx, 4
mov word ptr [esp + eax*8 + 020h], bx
mov word ptr [esp + eax*8 + 022h], cx
mov byte ptr [esp + eax*8 + 024h], 4
mov byte ptr [esp + eax*8 + 025h], bl
mov byte ptr [esp + eax*8 + 026h], 0Ah
mov byte ptr [esp + eax*8 + 027h], bl
inc eax
or byte ptr [esi + 0Ch], 8
mov dword ptr [esi + 8], edx
loc_5d6122:
lea edx, [ebp + 034h]
mov word ptr [esp + eax*8 + 020h], 0FFh
mov word ptr [esp + eax*8 + 022h], bx
mov byte ptr [esp + eax*8 + 024h], 011h
mov byte ptr [esp + eax*8 + 025h], bl
mov byte ptr [esp + eax*8 + 026h], bl
mov byte ptr [esp + eax*8 + 027h], bl
push edx
lea eax, [esp + 024h]
push eax
call near ptr _RwD3D9CreateVertexDeclaration
add esp, 8
test eax, eax
je short loc_5d6171
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ebp + 03Ch]
imul eax, ecx
push edi
push esi
push eax
push ecx
mov byte ptr [esi + 0Eh], 1
call near ptr _RwD3D9CreateVertexBuffer
add esp, 010h
test eax, eax
jne short loc_5d617b
loc_5d6171:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 038h
ret
loc_5d617b:
mov eax, dword ptr [ebp + 4]
cmp eax, ebx
mov dword ptr [ebp + 030h], ebx
jle short loc_5d61a8
lea ecx, [ebp + 054h]
mov dword ptr [esp + 014h], eax
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5d6190:
mov eax, dword ptr [edi]
xor edx, edx
div dword ptr [esi + 8]
mov edx, dword ptr [ecx - 010h]
add ecx, 024h
add eax, edx
mov dword ptr [ecx - 024h], eax
dec dword ptr [esp + 014h]
jne short loc_5d6190
loc_5d61a8:
mov esi, dword ptr [esp + 018h]
loc_5d61ac:
cmp dword ptr [esp + 054h], ebx
mov dword ptr [esp + 014h], ebx
jne short loc_5d61fc
mov eax, dword ptr [ebp + 010h]
mov edx, dword ptr [eax]
lea ecx, [ebp + 010h]
push 0800h
lea edi, [esp + 018h]
push edi
mov edi, dword ptr [ecx + 8]
imul edi, dword ptr [ebp + 03Ch]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [ecx + 4]
push edi
push ecx
mov dword ptr [esp + 064h], 0FFFh
push eax
jmp short loc_5d623a
loc_5d61e3:
mov eax, dword ptr [ebp + 034h]
lea edx, [esp + 018h]
push edx
lea edx, [esp + 024h]
push edx
mov dword ptr [esp + 020h], ebx
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 010h]
jmp short loc_5d61ac
loc_5d61fc:
movzx ecx, word ptr [esi + 0Ch]
cmp ecx, 0FFFh
lea eax, [ebp + 010h]
mov dword ptr [esp + 054h], ecx
mov dword ptr [esp + 018h], eax
je short loc_5d621f
movzx edx, word ptr [eax + 0Ch]
db 085h,0D1h ; test ecx, edx
je near ptr loc_5d63cd
loc_5d621f:
mov ecx, dword ptr [eax]
mov edx, dword ptr [ecx]
push 0800h
lea edi, [esp + 018h]
push edi
mov edi, dword ptr [eax + 8]
imul edi, dword ptr [ebp + 03Ch]
mov eax, dword ptr [eax + 4]
push edi
push eax
push ecx
loc_5d623a:
call dword ptr [edx + 02Ch]
mov ecx, dword ptr [esp + 014h]
cmp ecx, ebx
je near ptr loc_5d63cd
test byte ptr [esp + 054h], 2
je short loc_5d629b
mov edx, dword ptr [esp + 01Ch]
mov edx, dword ptr [edx + 014h]
xor eax, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5d6260:
cmp byte ptr [esp + eax*8 + 026h], bl
jne short loc_5d626c
cmp byte ptr [esp + eax*8 + 027h], bl
je short loc_5d626f
loc_5d626c:
inc eax
jmp short loc_5d6260
loc_5d626f:
movzx edi, word ptr [esp + eax*8 + 020h]
shl edi, 4
mov edi, dword ptr [edi + ebp*1 + 018h]
push edi
mov edi, dword ptr [ebp + 03Ch]
push edi
push edx
movzx edx, word ptr [esp + eax*8 + 02Eh]
movzx eax, byte ptr [esp + eax*8 + 030h]
add edx, ecx
push edx
push eax
call near ptr __rpD3D9VertexDeclarationInstV3d
mov ecx, dword ptr [esp + 028h]
add esp, 014h
loc_5d629b:
cmp byte ptr [esp + 04Ch], bl
je short loc_5d62ec
test byte ptr [esp + 054h], 010h
je short loc_5d62ec
mov edx, dword ptr [esi + 034h]
xor eax, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d62b0:
cmp byte ptr [esp + eax*8 + 026h], 5
jne short loc_5d62bd
cmp byte ptr [esp + eax*8 + 027h], bl
je short loc_5d62c0
loc_5d62bd:
inc eax
jmp short loc_5d62b0
loc_5d62c0:
movzx edi, word ptr [esp + eax*8 + 020h]
shl edi, 4
mov edi, dword ptr [edi + ebp*1 + 018h]
push edi
mov edi, dword ptr [ebp + 03Ch]
push edi
push edx
movzx edx, word ptr [esp + eax*8 + 02Eh]
movzx eax, byte ptr [esp + eax*8 + 030h]
add edx, ecx
push edx
push eax
call near ptr __rpD3D9VertexDeclarationInstV2d
mov ecx, dword ptr [esp + 028h]
add esp, 014h
loc_5d62ec:
cmp byte ptr [esp + 012h], bl
je short loc_5d633e
test byte ptr [esp + 054h], 4
je short loc_5d633e
mov edx, dword ptr [esp + 01Ch]
mov edx, dword ptr [edx + 018h]
xor eax, eax
loc_5d6302:
cmp byte ptr [esp + eax*8 + 026h], 3
jne short loc_5d630f
cmp byte ptr [esp + eax*8 + 027h], bl
je short loc_5d6312
loc_5d630f:
inc eax
jmp short loc_5d6302
loc_5d6312:
movzx edi, word ptr [esp + eax*8 + 020h]
shl edi, 4
mov edi, dword ptr [edi + ebp*1 + 018h]
push edi
mov edi, dword ptr [ebp + 03Ch]
push edi
push edx
movzx edx, word ptr [esp + eax*8 + 02Eh]
movzx eax, byte ptr [esp + eax*8 + 030h]
add edx, ecx
push edx
push eax
call near ptr __rpD3D9VertexDeclarationInstV3d
mov ecx, dword ptr [esp + 028h]
add esp, 014h
loc_5d633e:
cmp byte ptr [esp + 013h], bl
je short loc_5d63bd
test byte ptr [esp + 054h], 8
je short loc_5d63bd
xor eax, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5d6350:
cmp byte ptr [esp + eax*8 + 026h], 0Ah
jne short loc_5d635d
cmp byte ptr [esp + eax*8 + 027h], bl
je short loc_5d6360
loc_5d635d:
inc eax
jmp short loc_5d6350
loc_5d6360:
mov edx, dword ptr ds:[_ZN25CCustomBuildingDNPipeline30ms_extraVertColourPluginOffsetE]
mov edx, dword ptr [edx + esi*1]
mov edi, dword ptr [ebp + 018h]
mov dword ptr [esp + 04Ch], edx
mov edx, dword ptr [ebp + 4]
lea eax, [esp + eax*8 + 022h]
mov dword ptr [esp + 054h], edx
mov dword ptr [esp + 01Ch], eax
lea esi, [ebp + 044h]
loc_5d6382:
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
push edi
push edx
mov edx, dword ptr [esp + 054h]
lea edx, [edx + eax*4]
imul eax, edi
push edx
mov edx, dword ptr [esp + 028h]
movzx edx, word ptr [edx]
add ecx, eax
add edx, ecx
push edx
call near ptr __rpD3D9VertexDeclarationInstColor
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 064h]
add esp, 010h
add esi, 024h
dec eax
mov dword ptr [esp + 054h], eax
jne short loc_5d6382
loc_5d63bd:
cmp ecx, ebx
je short loc_5d63cd
mov eax, dword ptr [esp + 018h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 030h]
loc_5d63cd:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 038h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
