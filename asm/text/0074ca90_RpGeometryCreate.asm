.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryAddMorphTargets:near
extern _RwEngineInstance:byte
extern _Z10RwErrorSetP7RwError:near
extern _Z27_rpMaterialListDeinitializeP14RpMaterialList:near
extern _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv:near
extern _Z8_rwerroriz:near
extern __rpMaterialListInitialize:near
extern _geometryTKList:byte
public _RpGeometryCreate
public loc_74cae0
public loc_74caed
public loc_74cafc
public loc_74cb1d
public loc_74cb2b
public loc_74cb32
public loc_74cbe2
public loc_74cbf3
public loc_74cc01
public loc_74cc13
public loc_74cc20
public loc_74cc52
public loc_74cc5a
public loc_74cc6d
public loc_74cc85
public loc_74cca5
.text segment byte public use32 'CODE'
_RpGeometryCreate:
mov eax, dword ptr [esp + 4]
sub esp, 8
push ebx
push ebp
push esi
push edi
xor edi, edi
cmp eax, edi
jl near ptr loc_74cca5
cmp eax, 010000h
jge near ptr loc_74cc85
cmp dword ptr [esp + 020h], edi
jl near ptr loc_74cca5
mov ebx, dword ptr [esp + 024h]
mov esi, dword ptr ds:[_geometryTKList]
mov eax, ebx
and eax, 0FFh
test ebx, 0FF0000h
je short loc_74cae0
xor ecx, ecx
mov cl, byte ptr [esp + 026h]
mov ebp, ecx
jmp near ptr loc_74cc5a
loc_74cae0:
test bl, bl
jns near ptr loc_74cc52
mov ebp, 2
loc_74caed:
mov edx, 1
cmp edx, ebp
sbb ecx, ecx
and ecx, 080h
loc_74cafc:
and al, 07Bh
or eax, ecx
mov ecx, ebx
and ecx, 01000000h
mov dword ptr [esp + 024h], eax
mov dword ptr [esp + 010h], ecx
jne short loc_74cb32
test al, 8
je short loc_74cb1d
mov eax, dword ptr [esp + 01Ch]
lea esi, [esi + eax*4]
loc_74cb1d:
cmp ebp, edi
jbe short loc_74cb2b
mov ecx, ebp
imul ecx, dword ptr [esp + 01Ch]
lea esi, [esi + ecx*8]
loc_74cb2b:
mov edx, dword ptr [esp + 020h]
lea esi, [esi + edx*8]
loc_74cb32:
mov eax, dword ptr ds:[_RwEngineInstance]
push 03000Fh
push esi
call dword ptr [eax + 0134h]
mov esi, eax
add esp, 8
cmp esi, edi
je near ptr loc_74cca5
lea eax, [esi + 020h]
push eax
call near ptr __rpMaterialListInitialize
add esp, 4
test eax, eax
je near ptr loc_74cca5
lea edx, [esi + 034h]
mov dword ptr [esi + 05Ch], edi
mov dword ptr [esi + 018h], edi
mov dword ptr [esi + 4], edi
mov dword ptr [esi + 058h], edi
mov word ptr [esi + 0Ch], di
mov dword ptr [esi + 054h], edi
mov ecx, 8
xor eax, eax
mov edi, edx
mov byte ptr [esi], 8
mov byte ptr [esi + 1], 0
mov byte ptr [esi + 2], 0
mov byte ptr [esi + 3], 0
mov word ptr [esi + 0Eh], 1
mov dword ptr [esi + 01Ch], ebp
rep stosd
mov edi, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
and ebx, 0F000000h
mov dword ptr [esi + 030h], eax
mov dword ptr [esi + 02Ch], eax
mov eax, dword ptr [esp + 010h]
or ebx, edi
mov edi, dword ptr [esp + 01Ch]
test eax, eax
mov dword ptr [esi + 010h], ecx
mov dword ptr [esi + 8], ebx
mov dword ptr [esi + 014h], edi
jne short loc_74cc20
mov eax, dword ptr ds:[_geometryTKList]
mov bl, byte ptr [esp + 024h]
add eax, esi
test bl, 8
je short loc_74cbe2
test edi, edi
je short loc_74cbe2
mov dword ptr [esi + 030h], eax
lea eax, [eax + edi*4]
loc_74cbe2:
test ebp, ebp
jbe short loc_74cc01
test edi, edi
je short loc_74cc01
test ebp, ebp
jbe short loc_74cc01
shl edi, 3
mov ecx, edx
loc_74cbf3:
mov dword ptr [ecx], eax
add eax, edi
add ecx, 4
dec ebp
jne short loc_74cbf3
mov ecx, dword ptr [esp + 020h]
loc_74cc01:
test ecx, ecx
je short loc_74cc20
mov dword ptr [esi + 02Ch], eax
xor eax, eax
test ecx, ecx
jle short loc_74cc20
mov edx, 0FFFFh
loc_74cc13:
mov edi, dword ptr [esi + 02Ch]
inc eax
cmp eax, ecx
mov word ptr [edi + eax*8 - 2], dx
jl short loc_74cc13
loc_74cc20:
push 1
push esi
call near ptr _RpGeometryAddMorphTargets
add esp, 8
test eax, eax
jge short loc_74cc6d
lea eax, [esi + 020h]
push eax
call near ptr _Z27_rpMaterialListDeinitializeP14RpMaterialList
mov ecx, dword ptr ds:[_RwEngineInstance]
push esi
call dword ptr [ecx + 0138h]
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_74cc52:
mov ebp, ebx
shr ebp, 2
and ebp, 1
loc_74cc5a:
cmp ebp, 1
jne near ptr loc_74caed
mov ecx, 4
jmp near ptr loc_74cafc
loc_74cc6d:
push esi
push offset _geometryTKList
call near ptr _Z27_rwPluginRegistryInitObjectPK16RwPluginRegistryPv
add esp, 8
mov eax, esi
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_74cc85:
push 6
mov dword ptr [esp + 014h], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
loc_74cca5:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
add esp, 8
ret
db 090h
.text ends
end
