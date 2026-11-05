.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9CurrentRasterTarget:byte
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern unk_c97c30:byte
extern unk_c9bff4:byte
public _rwD3D9RasterCopyQuad
public loc_4caaf3
public loc_4caaff
public loc_4cab31
public loc_4cab43
public loc_4cab54
public loc_4cab5e
public loc_4cab70
public loc_4cab79
public loc_4caba7
public loc_4cabba
public loc_4cabcb
public loc_4cabd4
public loc_4cac32
public loc_4cac5b
public loc_4caca5
public loc_4cacc2
public loc_4cacfc
public loc_4cad1b
public loc_4cad28
public loc_4cad4c
public loc_4cad60
public loc_4cad74
.text segment byte public use32 'CODE'
_rwD3D9RasterCopyQuad:
sub esp, 034h
push esi
push edi
mov edi, eax
mov eax, dword ptr [edi]
cmp eax, edi
mov ecx, edi
mov dword ptr [esp + 010h], ecx
je short loc_4caaff
loc_4caaf3:
mov ecx, eax
mov eax, dword ptr [ecx]
cmp eax, ecx
mov dword ptr [esp + 010h], ecx
jne short loc_4caaf3
loc_4caaff:
cmp byte ptr [ecx + 020h], 2
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
je short loc_4cab43
mov dl, byte ptr [eax + ecx*1 + 9]
test dl, 0Fh
mov eax, dword ptr [eax + ecx*1]
mov ecx, dword ptr [eax]
je short loc_4cab31
movzx edx, dl
lea esi, [esp + 0Ch]
push esi
push 0
shr edx, 4
push edx
push eax
call dword ptr [ecx + 048h]
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
jmp short loc_4cab5e
loc_4cab31:
lea edx, [esp + 0Ch]
push edx
push 0
push eax
call dword ptr [ecx + 048h]
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
jmp short loc_4cab5e
loc_4cab43:
mov edx, dword ptr [eax + ecx*1 + 01Ch]
test edx, edx
je short loc_4cab54
mov ecx, dword ptr [eax + ecx*1]
mov dword ptr [esp + 0Ch], ecx
jmp short loc_4cab5e
loc_4cab54:
mov edx, dword ptr ds:[unk_c97c30]
mov dword ptr [esp + 0Ch], edx
loc_4cab5e:
push ebx
mov ebx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
mov ecx, dword ptr [ebx]
cmp ecx, ebx
push ebp
mov ebp, ebx
je short loc_4cab79
mov edi, edi
loc_4cab70:
mov ebp, ecx
mov ecx, dword ptr [ebp]
cmp ecx, ebp
jne short loc_4cab70
loc_4cab79:
cmp byte ptr [ebp + 020h], 2
je short loc_4cabba
mov cl, byte ptr [eax + ebp*1 + 9]
test cl, 0Fh
mov eax, dword ptr [eax + ebp*1]
mov edx, dword ptr [eax]
je short loc_4caba7
movzx ecx, cl
lea esi, [esp + 010h]
push esi
push 0
shr ecx, 4
push ecx
push eax
call dword ptr [edx + 048h]
mov ebx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
jmp short loc_4cabd4
loc_4caba7:
lea ecx, [esp + 010h]
push ecx
push 0
push eax
call dword ptr [edx + 048h]
mov ebx, dword ptr ds:[__RwD3D9CurrentRasterTarget]
jmp short loc_4cabd4
loc_4cabba:
mov ecx, dword ptr [eax + ebp*1 + 01Ch]
test ecx, ecx
je short loc_4cabcb
mov edx, dword ptr [eax + ebp*1]
mov dword ptr [esp + 010h], edx
jmp short loc_4cabd4
loc_4cabcb:
mov eax, dword ptr ds:[unk_c97c30]
mov dword ptr [esp + 010h], eax
loc_4cabd4:
movsx eax, word ptr [edi + 01Ch]
movsx edx, word ptr [edi + 01Eh]
mov esi, dword ptr [edi + 0Ch]
mov edi, dword ptr [edi + 010h]
mov ecx, eax
mov dword ptr [esp + 034h], ecx
add ecx, esi
mov dword ptr [esp + 03Ch], ecx
lea ecx, [edi + edx*1]
mov dword ptr [esp + 040h], ecx
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [esp + 038h], edx
test ecx, ecx
movsx ecx, word ptr [ebx + 01Ch]
mov dword ptr [esp + 01Ch], edx
je short loc_4cac32
mov edi, dword ptr [esp + 048h]
add ecx, dword ptr [edi]
mov dword ptr [esp + 024h], ecx
movsx esi, word ptr [ebx + 01Eh]
add esi, dword ptr [edi + 4]
mov ebx, dword ptr [edi + 8]
add ebx, ecx
mov ecx, dword ptr [edi + 0Ch]
add ecx, esi
mov dword ptr [esp + 028h], esi
mov dword ptr [esp + 02Ch], ebx
mov dword ptr [esp + 030h], ecx
jmp short loc_4cac5b
loc_4cac32:
mov edx, dword ptr [esp + 048h]
add ecx, dword ptr [edx]
mov dword ptr [esp + 024h], ecx
movsx edx, word ptr [ebx + 01Eh]
mov ebx, dword ptr [esp + 048h]
add edx, dword ptr [ebx + 4]
add esi, ecx
add edi, edx
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 02Ch], esi
mov dword ptr [esp + 030h], edi
loc_4cac5b:
mov cl, byte ptr [ebp + 020h]
cmp cl, 2
je short loc_4cacc2
cmp cl, 5
je short loc_4cacc2
mov ecx, dword ptr [esp + 018h]
mov cl, byte ptr [ecx + 020h]
cmp cl, 2
je short loc_4caca5
cmp cl, 5
je short loc_4caca5
lea ecx, [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 014h]
push ecx
lea ecx, [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov dword ptr [esp + 030h], edx
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 078h]
jmp near ptr loc_4cad4c
loc_4caca5:
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [eax]
push ecx
mov ecx, dword ptr [esp + 018h]
push ecx
push eax
call dword ptr [edx + 080h]
jmp near ptr loc_4cad4c
loc_4cacc2:
mov ecx, dword ptr [esp + 018h]
mov cl, byte ptr [ecx + 020h]
cmp cl, 2
je short loc_4cacfc
cmp cl, 5
je short loc_4cacfc
lea ecx, [esp + 01Ch]
push ecx
mov ecx, dword ptr [esp + 014h]
push ecx
lea ecx, [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr ds:[__RwD3DDevice]
push ecx
mov dword ptr [esp + 030h], edx
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 078h]
jmp short loc_4cad4c
loc_4cacfc:
mov ecx, dword ptr [esp + 04Ch]
xor eax, eax
test ecx, ecx
mov ecx, dword ptr ds:[unk_c9bff4]
je short loc_4cad1b
test ecx, 02000200h
je short loc_4cad28
mov eax, 2
jmp short loc_4cad28
loc_4cad1b:
test ecx, 01000100h
je short loc_4cad28
mov eax, 1
loc_4cad28:
mov ecx, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [ecx]
push eax
lea eax, [esp + 028h]
push eax
mov eax, dword ptr [esp + 018h]
push eax
lea eax, [esp + 040h]
push eax
mov eax, dword ptr [esp + 024h]
push eax
push ecx
call dword ptr [edx + 088h]
loc_4cad4c:
mov esi, eax
cmp byte ptr [ebp + 020h], 2
pop ebp
pop ebx
je short loc_4cad60
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4cad60:
mov edx, dword ptr [esp + 010h]
cmp byte ptr [edx + 020h], 2
je short loc_4cad74
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
loc_4cad74:
xor eax, eax
test esi, esi
pop edi
setge al
pop esi
add esp, 034h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
