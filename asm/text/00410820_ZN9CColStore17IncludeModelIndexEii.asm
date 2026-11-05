.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColStore11ms_pColPoolE:byte
public _ZN9CColStore17IncludeModelIndexEii
public loc_410837
public loc_41083e
public loc_41084e
public loc_41085a
.text segment byte public use32 'CODE'
_ZN9CColStore17IncludeModelIndexEii:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_410837
xor eax, eax
jmp short loc_41083e
loc_410837:
mov edx, dword ptr [ecx]
imul eax, eax, 02Ch
add eax, edx
loc_41083e:
movsx edx, word ptr [eax + 022h]
mov ecx, dword ptr [esp + 8]
cmp ecx, edx
jge short loc_41084e
mov word ptr [eax + 022h], cx
loc_41084e:
movsx edx, word ptr [eax + 024h]
cmp ecx, edx
jle short loc_41085a
mov word ptr [eax + 024h], cx
loc_41085a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
