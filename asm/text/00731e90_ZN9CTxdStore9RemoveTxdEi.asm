.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z22RwTexDictionaryDestroyP15RwTexDictionary:near
extern _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_:near
extern _Z32RemoveIfRefCountIsGreaterThanOneP9RwTexturePv:near
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _ZN9CTxdStore9RemoveTxdEi
public loc_731ea8
public loc_731eb0
public loc_731ed4
public loc_731eee
public loc_731ef6
public loc_731f0f
.text segment byte public use32 'CODE'
_ZN9CTxdStore9RemoveTxdEi:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
push esi
jns short loc_731ea8
xor esi, esi
jmp short loc_731eb0
loc_731ea8:
mov edx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea esi, [edx + eax*4]
loc_731eb0:
mov eax, dword ptr [esi]
test eax, eax
je short loc_731ed4
push 0
push offset _Z32RemoveIfRefCountIsGreaterThanOneP9RwTexturePv
push eax
call near ptr _Z29RwTexDictionaryForAllTexturesPK15RwTexDictionaryPFP9RwTextureS3_PvES4_
mov eax, dword ptr [esi]
push eax
call near ptr _Z22RwTexDictionaryDestroyP15RwTexDictionary
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
add esp, 010h
loc_731ed4:
mov ax, word ptr [esi + 6]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_731f0f
mov edx, dword ptr [ecx + 4]
movsx eax, ax
cmp byte ptr [eax + edx*1], 0
jns short loc_731eee
xor ecx, ecx
jmp short loc_731ef6
loc_731eee:
mov ecx, dword ptr [ecx]
lea edx, [eax + eax*2]
lea ecx, [ecx + edx*4]
loc_731ef6:
dec word ptr [ecx + 4]
cmp word ptr [ecx + 4], 0
jg short loc_731f0f
add eax, 04E20h
push eax
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_731f0f:
mov dword ptr [esi], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
