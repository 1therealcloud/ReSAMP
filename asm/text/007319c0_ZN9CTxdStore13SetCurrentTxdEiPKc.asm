.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RwTexDictionarySetCurrentP15RwTexDictionary:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _ZN9CTxdStore13SetCurrentTxdEiPKc
public loc_7319e0
.text segment byte public use32 'CODE'
_ZN9CTxdStore13SetCurrentTxdEiPKc:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_7319e0
xor eax, eax
mov edx, dword ptr [eax]
mov dword ptr [esp + 4], edx
jmp near ptr _Z25RwTexDictionarySetCurrentP15RwTexDictionary
loc_7319e0:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
mov edx, dword ptr [ecx + eax*4]
lea eax, [ecx + eax*4]
mov dword ptr [esp + 4], edx
jmp near ptr _Z25RwTexDictionarySetCurrentP15RwTexDictionary
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
