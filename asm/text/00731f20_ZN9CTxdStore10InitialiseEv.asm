.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPool_CTexDictionary__constructor:near
extern _CPool_CTexDictionary__allocate:near
extern _Z14TxdStoreLoadCBPKcS0_:near
extern _Z24RwTextureSetFindCallBackPFP9RwTexturePKcE:near
extern _Z24RwTextureSetReadCallBackPFP9RwTexturePKcS2_E:near
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _ZN9CTxdStore14TxdStoreFindCBEPKc:near
extern _Znwj:near
extern _defaultTxds:byte
extern _eh_handler_731f20:near
extern aTexdictionary:byte
extern unk_872aec:byte
public _ZN9CTxdStore10InitialiseEv
public loc_731f6d
public loc_731f6f
public loc_731f7f
public loc_731f86
.text segment byte public use32 'CODE'
_ZN9CTxdStore10InitialiseEv:
push -1
push offset _eh_handler_731f20
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
test ecx, ecx
jne short loc_731f7f
push 014h
call near ptr _Znwj
add esp, 4
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
test eax, eax
mov dword ptr [esp + 0Ch], 0
je short loc_731f6d
push offset aTexdictionary
push 01388h
mov ecx, eax
call near ptr CPool_CTexDictionary__constructor
jmp short loc_731f6f
loc_731f6d:
xor eax, eax
loc_731f6f:
mov ecx, eax
mov dword ptr [esp + 0Ch], 0FFFFFFFFh
mov dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE], ecx
loc_731f7f:
push esi
push edi
mov edi, offset _defaultTxds
loc_731f86:
call near ptr _CPool_CTexDictionary__allocate
mov esi, eax
push offset unk_872aec
mov dword ptr [esi], 0
mov word ptr [esi + 4], 0
mov word ptr [esi + 6], 0FFFFh
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov dword ptr [esi + 8], eax
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
sub esi, dword ptr [ecx]
mov eax, 02AAAAAABh
imul esi
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
mov word ptr [edi], dx
add edi, 2
add esp, 4
cmp edi, offset _ZN9CTxdStore11ms_pTxdPoolE
jl short loc_731f86
push offset _ZN9CTxdStore14TxdStoreFindCBEPKc
call near ptr _Z24RwTextureSetFindCallBackPFP9RwTexturePKcE
push offset _Z14TxdStoreLoadCBPKcS0_
call near ptr _Z24RwTextureSetReadCallBackPFP9RwTexturePKcS2_E
mov ecx, dword ptr [esp + 014h]
add esp, 8
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
