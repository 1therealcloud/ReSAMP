.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
extern _pl253F2F5_TK:byte
public _txdInitParent
public loc_731d68
public loc_731d70
public loc_731d87
public loc_731d8f
public loc_731db7
public loc_731dc4
.text segment byte public use32 'CODE'
_txdInitParent:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [esi + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_731d68
xor ecx, ecx
jmp short loc_731d70
loc_731d68:
mov ecx, dword ptr [esi]
lea eax, [eax + eax*2]
lea ecx, [ecx + eax*4]
loc_731d70:
mov ax, word ptr [ecx + 6]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je short loc_731dc4
movsx eax, ax
cmp byte ptr [edx + eax*1], 0
jns short loc_731d87
xor eax, eax
jmp short loc_731d8f
loc_731d87:
lea edx, [eax + eax*2]
mov eax, dword ptr [esi]
lea eax, [eax + edx*4]
loc_731d8f:
mov edx, dword ptr [ecx]
mov eax, dword ptr [eax]
mov esi, dword ptr ds:[_pl253F2F5_TK]
mov dword ptr [esi + edx*1], eax
movsx eax, word ptr [ecx + 6]
mov ecx, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov edx, dword ptr [ecx + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_731db7
xor eax, eax
inc word ptr [eax + 4]
pop esi
ret
loc_731db7:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*2]
inc word ptr [ecx + eax*4 + 4]
lea eax, [ecx + eax*4]
loc_731dc4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
