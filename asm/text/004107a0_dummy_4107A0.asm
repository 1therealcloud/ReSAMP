.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColStore11ms_pColPoolE:byte
public dummy_4107A0
public loc_4107ba
.text segment byte public use32 'CODE'
dummy_4107A0:
mov ecx, dword ptr ds:[_ZN9CColStore11ms_pColPoolE]
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [edx + eax*1], 0
jns short loc_4107ba
xor eax, eax
inc word ptr [eax + 026h]
ret
loc_4107ba:
mov edx, dword ptr [ecx]
imul eax, eax, 02Ch
add eax, edx
inc word ptr [eax + 026h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
