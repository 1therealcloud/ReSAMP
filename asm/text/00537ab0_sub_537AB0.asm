.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColStore11ms_pColPoolE:byte
public _sub_537AB0
public loc_537aca
.text segment byte public use32 'CODE'
_sub_537AB0:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_537aca
xor eax, eax
movsx eax, word ptr [eax + 024h]
ret
loc_537aca:
mov edx, dword ptr [ecx]
imul eax, eax, 02Ch
add eax, edx
movsx eax, word ptr [eax + 024h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
