.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25RwTexDictionaryGetCurrentv:near
extern _savedTexDictionary:byte
public _ZN9CTxdStore14PushCurrentTxdEv
.text segment byte public use32 'CODE'
_ZN9CTxdStore14PushCurrentTxdEv:
call near ptr _Z25RwTexDictionaryGetCurrentv
mov dword ptr ds:[_savedTexDictionary], eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
