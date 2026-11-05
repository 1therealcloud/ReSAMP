.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z28RwTexDictionaryGtaStreamReadP8RwStream:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _txdInitParent:near
public _txdReadWithParent
public loc_731de9
public loc_731df1
public loc_731e20
public loc_731e2d
.text segment byte public use32 'CODE'
_txdReadWithParent:
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov ecx, dword ptr [eax + 4]
push ebx
mov ebx, dword ptr [esp + 8]
cmp byte ptr [ebx + ecx*1], 0
push esi
push edi
jns short loc_731de9
xor esi, esi
jmp short loc_731df1
loc_731de9:
mov eax, dword ptr [eax]
lea edx, [ebx + ebx*2]
lea esi, [eax + edx*4]
loc_731df1:
mov edi, dword ptr [esp + 014h]
push 0
push 0
push 016h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_731e2d
push edi
call near ptr _Z28RwTexDictionaryGtaStreamReadP8RwStream
add esp, 4
test eax, eax
mov dword ptr [esi], eax
je short loc_731e20
push ebx
call near ptr _txdInitParent
add esp, 4
loc_731e20:
mov ecx, dword ptr [esi]
pop edi
xor eax, eax
test ecx, ecx
pop esi
setne al
pop ebx
ret
loc_731e2d:
pop edi
pop esi
xor al, al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
