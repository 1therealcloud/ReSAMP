.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c6aa5c:byte
extern unk_c6aab0:byte
public _sub_7135C0
public loc_7135d0
public loc_7135df
public loc_7135e2
.text segment byte public use32 'CODE'
_sub_7135C0:
mov ecx, dword ptr ds:[unk_c6aa5c]
xor eax, eax
test ecx, ecx
jle short loc_7135df
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_7135d0:
mov dl, byte ptr [eax + unk_c6aab0]
test dl, dl
je short loc_7135e2
inc eax
cmp eax, ecx
jl short loc_7135d0
loc_7135df:
or eax, 0FFFFFFFFh
loc_7135e2:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
