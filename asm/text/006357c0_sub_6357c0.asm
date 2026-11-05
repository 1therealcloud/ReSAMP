.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c188f0:byte
extern unk_c188fc:byte
extern unk_c18bf0:byte
public sub_6357c0
public loc_6357d0
public loc_6357e2
.text segment byte public use32 'CODE'
sub_6357c0:
push esi
mov esi, dword ptr [esp + 8]
xor eax, eax
xor edx, edx
mov ecx, offset unk_c188f0
mov edi, edi
loc_6357d0:
cmp dword ptr [ecx], esi
je short loc_6357e2
add ecx, 010h
inc edx
cmp ecx, offset unk_c18bf0
jl short loc_6357d0
pop esi
ret
loc_6357e2:
shl edx, 4
mov eax, dword ptr [edx + unk_c188fc]
pop esi
ret
db 090h,090h,090h
.text ends
end
