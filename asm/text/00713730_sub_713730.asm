.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c6c158:byte
public _sub_713730
public loc_713743
public loc_71374f
.text segment byte public use32 'CODE'
_sub_713730:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
cmp eax, ecx
jge short loc_713743
xor eax, eax
mov byte ptr [eax + unk_c6c158], cl
ret
loc_713743:
cmp eax, 015Dh
jle short loc_71374f
mov eax, 015Dh
loc_71374f:
mov byte ptr [eax + unk_c6c158], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
