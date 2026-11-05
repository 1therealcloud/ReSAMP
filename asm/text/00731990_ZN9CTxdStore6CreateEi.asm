.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwTexDictionaryCreatev:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _ZN9CTxdStore6CreateEi
public loc_7319af
.text segment byte public use32 'CODE'
_ZN9CTxdStore6CreateEi:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
push esi
jns short loc_7319af
xor esi, esi
call near ptr _Z21RwTexDictionaryCreatev
mov dword ptr [esi], eax
pop esi
ret
loc_7319af:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
lea esi, [ecx + eax*4]
call near ptr _Z21RwTexDictionaryCreatev
mov dword ptr [esi], eax
pop esi
ret
.text ends
end
