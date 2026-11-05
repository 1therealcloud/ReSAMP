.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _getTexDictionaryUsageCount
public loc_731aba
.text segment byte public use32 'CODE'
_getTexDictionaryUsageCount:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_731aba
xor eax, eax
movsx eax, word ptr [eax + 4]
ret
loc_731aba:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea eax, [ecx + eax*4]
movsx eax, word ptr [eax + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
