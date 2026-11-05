.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c6aab0:byte
extern unk_c6ab64:byte
public sub_7135f0
public loc_713609
public loc_713615
.text segment byte public use32 'CODE'
sub_7135f0:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
cmp eax, ecx
jge short loc_713609
xor eax, eax
mov byte ptr [eax + unk_c6aab0], cl
mov byte ptr [eax + unk_c6ab64], cl
ret
loc_713609:
cmp eax, 0B3h
jle short loc_713615
mov eax, 0B3h
loc_713615:
mov byte ptr [eax + unk_c6aab0], cl
mov byte ptr [eax + unk_c6ab64], cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
