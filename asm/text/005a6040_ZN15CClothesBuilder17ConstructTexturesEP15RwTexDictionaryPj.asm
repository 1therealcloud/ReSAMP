.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTexDictionaryFindNamedTexture:near
extern _Z15GetFirstTextureP15RwTexDictionary:near
extern _Z16RwTextureDestroyP9RwTexture:near
extern _Z16RwTextureSetNameP9RwTexturePKc:near
extern _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming19LoadRequestedModelsEv:near
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern _ZN15CClothesBuilder11CopyTextureEP9RwTexture:near
extern _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern fZero:byte
extern name_:byte
extern sub_5a4220:near
extern sub_5a5820:near
extern sub_5a59c0:near
extern sub_5a5bc0:near
extern unk_8d0a4c:byte
extern unk_8d0a50:byte
extern unk_8d0a54:byte
extern unk_8d0a58:byte
extern unk_8d0a5c:byte
extern unk_8d0a60:byte
extern unk_8d0a64:byte
extern unk_8d0a68:byte
extern unk_8d0a6c:byte
extern unk_8d0a70:byte
extern unk_8d0a74:byte
extern unk_8d0a78:byte
extern unk_8d0a80:byte
extern unk_8d0a88:byte
extern unk_8d0a8c:byte
extern unk_8d0a90:byte
extern unk_8d0a94:byte
extern unk_8d0a98:byte
extern unk_8d0a9c:byte
extern unk_8d0aa0:byte
public _ZN15CClothesBuilder17ConstructTexturesEP15RwTexDictionaryPjfff
public loc_5a606b
public loc_5a6078
public loc_5a608d
public loc_5a60cb
public loc_5a6100
public loc_5a6108
public loc_5a6170
public loc_5a6180
public loc_5a6200
public loc_5a6208
public loc_5a627e
public loc_5a6292
public loc_5a62d5
public loc_5a62e9
public loc_5a6309
public loc_5a6311
public loc_5a637c
public loc_5a638d
public loc_5a6414
public loc_5a6449
public loc_5a647d
public loc_5a64b2
public loc_5a64d8
public loc_5a64e0
public loc_5a6519
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder17ConstructTexturesEP15RwTexDictionaryPjfff:
sub esp, 010h
push ebx
push ebp
mov ebp, dword ptr [esp + 020h]
mov eax, dword ptr [ebp + 010h]
push esi
push edi
push eax
xor edi, edi
call near ptr sub_5a4220
add esp, 4
mov esi, eax
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
mov ebx, 4
add ebp, 014h
cmp ebx, 0Ch
loc_5a606b:
jge short loc_5a6078
mov edx, dword ptr [ebp]
lea ecx, [esp + 014h]
push ecx
push edx
jmp short loc_5a608d
loc_5a6078:
mov ecx, dword ptr ds:[unk_8d0a4c]
lea eax, [esp + 018h]
push eax
push ecx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
push eax
loc_5a608d:
push esi
push edi
call near ptr _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
mov esi, dword ptr [esp + 024h]
add esp, 010h
inc ebx
add ebp, 4
cmp ebx, 0Ch
mov edi, eax
jle short loc_5a606b
fld dword ptr [esp + 030h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5a60cb
fld dword ptr [esp + 02Ch]
fadd dword ptr [esp + 030h]
mov dword ptr [esp + 030h], 0
fstp dword ptr [esp + 02Ch]
loc_5a60cb:
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [edx]
push eax
call near ptr sub_5a4220
add esp, 8
mov dword ptr [esp + 010h], eax
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 018h]
cmp byte ptr [ecx + edx*1], 0
jns short loc_5a6100
xor eax, eax
jmp short loc_5a6108
loc_5a6100:
mov edx, dword ptr [eax]
lea ecx, [ecx + ecx*2]
lea eax, [edx + ecx*4]
loc_5a6108:
mov esi, dword ptr [eax]
mov eax, dword ptr ds:[unk_8d0a5c]
push eax
push esi
call near ptr _RwTexDictionaryFindNamedTexture
mov ecx, dword ptr ds:[unk_8d0a60]
push ecx
push esi
mov dword ptr [esp + 02Ch], eax
call near ptr _RwTexDictionaryFindNamedTexture
mov edx, dword ptr ds:[unk_8d0a64]
push edx
push esi
mov ebx, eax
call near ptr _RwTexDictionaryFindNamedTexture
mov ebp, eax
mov eax, dword ptr [esp + 034h]
push eax
call near ptr _ZN15CClothesBuilder11CopyTextureEP9RwTexture
mov edx, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 050h]
add esp, 01Ch
test edi, edi
mov esi, eax
mov eax, dword ptr [esp + 02Ch]
je short loc_5a6170
push edi
push 06Ch
push ecx
push edx
push eax
push ebp
push ebx
push esi
call near ptr sub_5a5bc0
push edi
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 024h
jmp short loc_5a6180
loc_5a6170:
push 06Ch
push ecx
push edx
push eax
push ebp
push ebx
push esi
call near ptr sub_5a59c0
add esp, 01Ch
loc_5a6180:
mov ecx, dword ptr [esp + 018h]
add ecx, 04E20h
push ecx
call near ptr _ZN10CStreaming11RemoveModelEi
mov eax, dword ptr ds:[unk_8d0a50]
add esp, 4
lea edx, [esp + 01Ch]
push edx
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr [esp + 018h]
add esp, 4
push eax
push ecx
push esi
call near ptr _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
mov edx, dword ptr ds:[name_]
push edx
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
mov eax, dword ptr [esp + 03Ch]
push esi
push eax
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov ecx, dword ptr [esp + 04Ch]
mov edx, dword ptr [ecx + 8]
push edx
call near ptr sub_5a4220
add esp, 028h
mov dword ptr [esp + 010h], eax
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov ecx, dword ptr [eax + 4]
mov edi, dword ptr [esp + 01Ch]
cmp byte ptr [edi + ecx*1], 0
jns short loc_5a6200
xor eax, eax
jmp short loc_5a6208
loc_5a6200:
mov eax, dword ptr [eax]
lea edx, [edi + edi*2]
lea eax, [eax + edx*4]
loc_5a6208:
mov ecx, dword ptr ds:[unk_8d0a68]
mov esi, dword ptr [eax]
push ecx
push esi
call near ptr _RwTexDictionaryFindNamedTexture
mov edx, dword ptr ds:[unk_8d0a6c]
push edx
push esi
mov ebx, eax
call near ptr _RwTexDictionaryFindNamedTexture
mov ebp, eax
mov eax, dword ptr ds:[unk_8d0a70]
push eax
push esi
call near ptr _RwTexDictionaryFindNamedTexture
push ebx
mov dword ptr [esp + 038h], eax
call near ptr _ZN15CClothesBuilder11CopyTextureEP9RwTexture
mov ecx, dword ptr [esp + 050h]
mov edx, dword ptr [esp + 04Ch]
push 06Ch
push ecx
mov ecx, dword ptr [esp + 040h]
push edx
mov esi, eax
mov eax, dword ptr [esp + 054h]
push eax
push ecx
push ebp
push esi
call near ptr sub_5a59c0
add edi, 04E20h
push edi
call near ptr _ZN10CStreaming11RemoveModelEi
mov edi, dword ptr [esp + 064h]
mov eax, dword ptr [edi + 4]
add esp, 03Ch
test eax, eax
je short loc_5a627e
lea edx, [esp + 028h]
push edx
jmp short loc_5a6292
loc_5a627e:
mov edx, dword ptr ds:[unk_8d0a54]
lea ecx, [esp + 028h]
push ecx
push edx
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
loc_5a6292:
push eax
mov eax, dword ptr [esp + 018h]
push eax
push esi
call near ptr _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
mov ecx, dword ptr ds:[unk_8d0a88]
add esp, 010h
push ecx
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
mov edx, dword ptr [esp + 02Ch]
push esi
push edx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov eax, dword ptr [edi + 0Ch]
add esp, 014h
test eax, eax
je short loc_5a62d5
push eax
call near ptr sub_5a4220
add esp, 4
jmp short loc_5a62e9
loc_5a62d5:
mov eax, dword ptr ds:[unk_8d0a58]
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
push eax
call near ptr sub_5a4220
add esp, 8
loc_5a62e9:
mov dword ptr [esp + 018h], eax
call near ptr _ZN10CStreaming19LoadRequestedModelsEv
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 028h]
cmp byte ptr [eax + edx*1], 0
jns short loc_5a6309
xor eax, eax
jmp short loc_5a6311
loc_5a6309:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
loc_5a6311:
mov edx, dword ptr ds:[unk_8d0a74]
mov esi, dword ptr [eax]
push edx
push esi
call near ptr _RwTexDictionaryFindNamedTexture
mov ebx, eax
mov eax, dword ptr ds:[unk_8d0a78]
push eax
push esi
call near ptr _RwTexDictionaryFindNamedTexture
add esp, 010h
test ebx, ebx
mov ebp, eax
je short loc_5a637c
push ebx
call near ptr _ZN15CClothesBuilder11CopyTextureEP9RwTexture
add esp, 4
test ebp, ebp
mov esi, eax
je short loc_5a638d
fld dword ptr [esp + 02Ch]
push 06Ch
fadd dword ptr [esp + 034h]
sub esp, 8
fadd dword ptr [esp + 040h]
fld dword ptr [esp + 03Ch]
fdiv st(0), st(1)
fstp dword ptr [esp + 4]
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 040h]
fdiv st(0), st(1)
fstp dword ptr [esp]
push ebp
push esi
fstp st(0)
call near ptr sub_5a5820
add esp, 014h
jmp short loc_5a638d
loc_5a637c:
push esi
call near ptr _Z15GetFirstTextureP15RwTexDictionary
push eax
call near ptr _ZN15CClothesBuilder11CopyTextureEP9RwTexture
add esp, 8
mov esi, eax
loc_5a638d:
mov ecx, dword ptr [esp + 028h]
add ecx, 04E20h
push ecx
call near ptr _ZN10CStreaming11RemoveModelEi
mov edx, dword ptr ds:[unk_8d0a80]
push edx
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
mov ebx, dword ptr [esp + 030h]
push esi
push ebx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
mov ecx, dword ptr [edi + 034h]
mov edx, dword ptr [esp + 02Ch]
lea eax, [esp + 024h]
push eax
push ecx
push edx
push 0
call near ptr _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
mov esi, eax
mov eax, dword ptr ds:[unk_8d0a8c]
push eax
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
push esi
push ebx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
mov edx, dword ptr [edi + 038h]
mov eax, dword ptr [esp + 044h]
lea ecx, [esp + 048h]
push ecx
push edx
push eax
push 0
call near ptr _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
mov esi, eax
add esp, 044h
test esi, esi
je short loc_5a6414
mov ecx, dword ptr ds:[unk_8d0a90]
push ecx
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
push esi
push ebx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
add esp, 010h
loc_5a6414:
mov eax, dword ptr [edi + 03Ch]
mov ecx, dword ptr [esp + 014h]
lea edx, [esp + 010h]
push edx
push eax
push ecx
push 0
call near ptr _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
mov esi, eax
add esp, 010h
test esi, esi
je short loc_5a6449
mov edx, dword ptr ds:[unk_8d0a94]
push edx
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
push esi
push ebx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
add esp, 010h
loc_5a6449:
mov ecx, dword ptr [edi + 040h]
mov edx, dword ptr [esp + 010h]
lea eax, [esp + 014h]
push eax
push ecx
push edx
push 0
call near ptr _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
mov esi, eax
add esp, 010h
test esi, esi
je short loc_5a647d
mov eax, dword ptr ds:[unk_8d0a98]
push eax
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
push esi
push ebx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
add esp, 010h
loc_5a647d:
mov edx, dword ptr [edi + 044h]
mov eax, dword ptr [esp + 014h]
lea ecx, [esp + 010h]
push ecx
push edx
push eax
push 0
call near ptr _ZN15CClothesBuilder12PutOnClothesEP9RwTextureS1_
mov esi, eax
add esp, 010h
test esi, esi
je short loc_5a64b2
mov ecx, dword ptr ds:[unk_8d0a9c]
push ecx
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
push esi
push ebx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
add esp, 010h
loc_5a64b2:
mov edi, dword ptr [esp + 010h]
cmp edi, -1
je short loc_5a6519
push 1
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [eax + 4]
mov cl, byte ptr [edi + edx*1]
add esp, 4
test cl, cl
jns short loc_5a64d8
xor eax, eax
jmp short loc_5a64e0
loc_5a64d8:
mov edx, dword ptr [eax]
lea ecx, [edi + edi*2]
lea eax, [edx + ecx*4]
loc_5a64e0:
mov eax, dword ptr [eax]
push eax
call near ptr _Z15GetFirstTextureP15RwTexDictionary
push eax
call near ptr _ZN15CClothesBuilder11CopyTextureEP9RwTexture
add edi, 04E20h
push edi
mov esi, eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 0Ch
test esi, esi
je short loc_5a6519
mov eax, dword ptr ds:[unk_8d0aa0]
push eax
push esi
call near ptr _Z16RwTextureSetNameP9RwTexturePKc
push esi
push ebx
call near ptr _Z25RwTexDictionaryAddTextureP15RwTexDictionaryP9RwTexture
add esp, 010h
loc_5a6519:
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
