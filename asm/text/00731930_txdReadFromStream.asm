.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RwStreamFindChunkP8RwStreamjPjS1_:near
extern _Z29RwTexDictionaryGtaStreamRead1P8RwStream:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _txdReadFromStream
public loc_731949
public loc_731951
public loc_73197f
.text segment byte public use32 'CODE'
_txdReadFromStream:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
push esi
push edi
jns short loc_731949
xor esi, esi
jmp short loc_731951
loc_731949:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea esi, [ecx + eax*4]
loc_731951:
mov edi, dword ptr [esp + 010h]
push 0
push 0
push 016h
push edi
call near ptr _Z17RwStreamFindChunkP8RwStreamjPjS1_
add esp, 010h
test eax, eax
je short loc_73197f
push edi
call near ptr _Z29RwTexDictionaryGtaStreamRead1P8RwStream
add esp, 4
xor edx, edx
test eax, eax
pop edi
mov dword ptr [esi], eax
setne dl
pop esi
mov al, dl
ret
loc_73197f:
pop edi
pop esi
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
