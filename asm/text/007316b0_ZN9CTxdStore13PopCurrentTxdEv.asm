.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RwTexDictionarySetCurrentP15RwTexDictionary:near
extern _savedTexDictionary:byte
public _ZN9CTxdStore13PopCurrentTxdEv
.text segment byte public use32 'CODE'
_ZN9CTxdStore13PopCurrentTxdEv:
mov eax, dword ptr ds:[_savedTexDictionary]
push eax
call near ptr _Z25RwTexDictionarySetCurrentP15RwTexDictionary
add esp, 4
mov dword ptr ds:[_savedTexDictionary], 0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
