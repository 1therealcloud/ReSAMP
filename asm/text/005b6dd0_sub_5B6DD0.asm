.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _sub_5B6DD0
public loc_5b6def
.text segment byte public use32 'CODE'
_sub_5B6DD0:
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_5b6def
mov cx, word ptr [esp + 8]
xor eax, eax
mov word ptr [eax + 6], cx
ret
loc_5b6def:
lea edx, [eax + eax*2]
mov eax, dword ptr [ecx]
mov cx, word ptr [esp + 8]
lea eax, [eax + edx*4]
mov word ptr [eax + 6], cx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
