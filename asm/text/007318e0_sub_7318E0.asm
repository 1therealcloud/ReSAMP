.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CTxdStore11ms_pTxdPoolE:byte
public _sub_7318E0
public loc_731900
public loc_731911
public loc_731919
public loc_73191c
.text segment byte public use32 'CODE'
_sub_7318E0:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN9CTxdStore11ms_pTxdPoolE]
mov esi, dword ptr [edi + 8]
xor eax, eax
test esi, esi
jle short loc_731919
mov ebx, dword ptr [edi + 4]
mov ebp, dword ptr [esp + 014h]
xor edx, edx
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_731900:
cmp byte ptr [ebx + eax*1], 0
js short loc_731911
mov ecx, dword ptr [edi]
add ecx, edx
je short loc_731911
cmp dword ptr [ecx + 8], ebp
je short loc_73191c
loc_731911:
inc eax
add edx, 0Ch
cmp eax, esi
jl short loc_731900
loc_731919:
or eax, 0FFFFFFFFh
loc_73191c:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
