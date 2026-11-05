.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _ZN9CTxdStore9RemoveRefEi
public loc_731a46
public loc_731a4e
public loc_731a68
.text segment byte public use32 'CODE'
_ZN9CTxdStore9RemoveRefEi:
mov eax, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 4]
cmp byte ptr [ecx + edx*1], 0
jns short loc_731a46
xor eax, eax
jmp short loc_731a4e
loc_731a46:
mov eax, dword ptr [eax]
lea edx, [ecx + ecx*2]
lea eax, [eax + edx*4]
loc_731a4e:
dec word ptr [eax + 4]
cmp word ptr [eax + 4], 0
jg short loc_731a68
add ecx, 04E20h
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN10CStreaming11RemoveModelEi
loc_731a68:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
