.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1a2c0:byte
extern unk_c1a45c:byte
extern unk_c1a4d8:byte
extern unk_c1a4dc:byte
public sub_699f50
public loc_699f61
public loc_699f75
public loc_699f7c
public loc_699f91
.text segment byte public use32 'CODE'
sub_699f50:
mov ecx, dword ptr ds:[unk_c1a4d8]
xor eax, eax
test ecx, ecx
jle short loc_699f91
mov edx, dword ptr [esp + 4]
push esi
loc_699f61:
cmp edx, dword ptr [eax*4 + unk_c1a4dc]
jne short loc_699f75
mov esi, dword ptr [eax*4 + unk_c1a2c0]
test esi, esi
jge short loc_699f7c
loc_699f75:
inc eax
cmp eax, ecx
jl short loc_699f61
pop esi
ret
loc_699f7c:
mov eax, dword ptr [eax*4 + unk_c1a2c0]
mov ecx, dword ptr [eax*4 + unk_c1a45c]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [edx], ecx
pop esi
loc_699f91:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
