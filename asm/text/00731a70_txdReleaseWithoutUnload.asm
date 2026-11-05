.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _txdReleaseWithoutUnload
public loc_731a8a
.text segment byte public use32 'CODE'
_txdReleaseWithoutUnload:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_731a8a
xor eax, eax
dec word ptr [eax + 4]
ret
loc_731a8a:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
dec word ptr [ecx + eax*4 + 4]
lea eax, [ecx + eax*4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
