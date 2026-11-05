.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29RwTexDictionaryGtaStreamRead2P8RwStreamP15RwTexDictionary:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _txdInitParent:near
public sub_731e40
public loc_731e58
public loc_731e60
public loc_731e7f
.text segment byte public use32 'CODE'
sub_731e40:
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov ecx, dword ptr [eax + 4]
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
cmp byte ptr [edi + ecx*1], 0
jns short loc_731e58
xor esi, esi
jmp short loc_731e60
loc_731e58:
mov eax, dword ptr [eax]
lea edx, [edi + edi*2]
lea esi, [eax + edx*4]
loc_731e60:
mov ecx, dword ptr [esi]
mov edx, dword ptr [esp + 010h]
push ecx
push edx
call near ptr _Z29RwTexDictionaryGtaStreamRead2P8RwStreamP15RwTexDictionary
add esp, 8
test eax, eax
mov dword ptr [esi], eax
je short loc_731e7f
push edi
call near ptr _txdInitParent
add esp, 4
loc_731e7f:
mov ecx, dword ptr [esi]
xor eax, eax
test ecx, ecx
pop edi
setne al
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
