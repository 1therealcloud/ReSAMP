.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3D9RasterExtOffset:byte
extern __RwD3DDevice:byte
extern unk_c98b40:byte
extern unk_c99248:byte
extern unk_c9924c:byte
extern unk_c992a8:byte
extern unk_c992ac:byte
extern unk_c9a4e8:byte
extern unk_c9a4ec:byte
extern unk_c9a508:byte
extern unk_c9a5d4:byte
extern unk_c9a5ec:byte
public __rwD3D9RWSetRasterStage
public loc_7fdce5
public loc_7fdce7
public loc_7fdd4e
public loc_7fdd68
public loc_7fddb3
public loc_7fddc6
public loc_7fddeb
public loc_7fde37
public loc_7fde41
.text segment byte public use32 'CODE'
__rwD3D9RWSetRasterStage:
mov edx, dword ptr [esp + 4]
push ebp
push esi
push edi
test edx, edx
je short loc_7fdce5
mov eax, dword ptr ds:[__RwD3D9RasterExtOffset]
lea esi, [eax + edx*1]
jmp short loc_7fdce7
loc_7fdce5:
xor esi, esi
loc_7fdce7:
mov ecx, dword ptr [esp + 014h]
mov edi, 1
test ecx, ecx
jne near ptr loc_7fddeb
test edx, edx
je short loc_7fdd68
mov al, byte ptr [esi + 8]
test al, al
je short loc_7fdd68
mov eax, dword ptr ds:[unk_c9a4ec]
test eax, eax
jne near ptr loc_7fddeb
mov eax, dword ptr ds:[unk_c9a4e8]
mov dword ptr ds:[unk_c9a4ec], edi
test eax, eax
jne near ptr loc_7fddeb
mov eax, dword ptr ds:[unk_c992ac]
mov dword ptr ds:[unk_c992a8], edi
test eax, eax
jne short loc_7fdd4e
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992ac], edi
mov dword ptr [eax*4 + unk_c98b40], 01Bh
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fdd4e:
mov eax, dword ptr ds:[unk_c9a5d4]
mov ebp, dword ptr ds:[unk_c99248]
cmp ebp, eax
je near ptr loc_7fddeb
mov dword ptr ds:[unk_c99248], eax
jmp short loc_7fddc6
loc_7fdd68:
mov eax, dword ptr ds:[unk_c9a4ec]
test eax, eax
je short loc_7fddeb
mov eax, dword ptr ds:[unk_c9a4e8]
mov dword ptr ds:[unk_c9a4ec], 0
test eax, eax
jne short loc_7fddeb
mov eax, dword ptr ds:[unk_c992ac]
mov dword ptr ds:[unk_c992a8], 0
test eax, eax
jne short loc_7fddb3
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992ac], edi
mov dword ptr [eax*4 + unk_c98b40], 01Bh
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fddb3:
mov eax, dword ptr ds:[unk_c99248]
test eax, eax
je short loc_7fddeb
mov dword ptr ds:[unk_c99248], 0
loc_7fddc6:
mov eax, dword ptr ds:[unk_c9924c]
test eax, eax
jne short loc_7fddeb
mov eax, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9924c], edi
mov dword ptr [eax*4 + unk_c98b40], 0Fh
inc eax
mov dword ptr ds:[unk_c9a5ec], eax
loc_7fddeb:
lea eax, [ecx + ecx*2]
cmp edx, dword ptr [eax*8 + unk_c9a508]
je short loc_7fde41
mov dword ptr [eax*8 + unk_c9a508], edx
mov eax, dword ptr ds:[__RwD3DDevice]
test edx, edx
mov edx, dword ptr [eax]
je short loc_7fde37
mov ebp, dword ptr [esi]
push ebp
push ecx
push eax
call dword ptr [edx + 0104h]
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_7fde41
mov ecx, dword ptr ds:[__RwD3DDevice]
mov eax, dword ptr [eax + 0400h]
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 0124h]
mov eax, edi
pop edi
pop esi
pop ebp
ret
loc_7fde37:
push 0
push ecx
push eax
call dword ptr [edx + 0104h]
loc_7fde41:
mov eax, edi
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
