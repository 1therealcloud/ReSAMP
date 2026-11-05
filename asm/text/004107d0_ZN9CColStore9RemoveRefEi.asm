.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColStore11ms_pColPoolE:byte
public _ZN9CColStore9RemoveRefEi
public loc_4107ea
.text segment byte public use32 'CODE'
_ZN9CColStore9RemoveRefEi:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_4107ea
xor eax, eax
dec word ptr [eax + 026h]
ret
loc_4107ea:
mov edx, dword ptr [ecx]
imul eax, eax, 02Ch
add eax, edx
dec word ptr [eax + 026h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
