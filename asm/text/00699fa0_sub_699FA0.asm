.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1a2c0:byte
extern unk_c1a31c:byte
extern unk_c1a4dc:byte
public _sub_699FA0
public loc_699fa6
public loc_699fba
public loc_699fc3
.text segment byte public use32 'CODE'
_sub_699FA0:
mov ecx, dword ptr [esp + 4]
xor eax, eax
loc_699fa6:
cmp ecx, dword ptr [eax*4 + unk_c1a4dc]
jne short loc_699fba
mov edx, dword ptr [eax*4 + unk_c1a2c0]
test edx, edx
jge short loc_699fc3
loc_699fba:
inc eax
cmp eax, 018h
jl short loc_699fa6
xor al, al
ret
loc_699fc3:
mov eax, dword ptr [eax*4 + unk_c1a2c0]
mov edx, dword ptr [esp + 8]
lea eax, [eax + eax*2]
lea ecx, [eax*4 + unk_c1a31c]
mov eax, dword ptr [ecx]
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov dword ptr [edx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov al, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
