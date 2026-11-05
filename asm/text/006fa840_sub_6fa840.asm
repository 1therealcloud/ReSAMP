.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CScripted2dEffects14ms_effectPairsE:byte
extern unk_c3ab00:byte
public sub_6fa840
public loc_6fa850
public loc_6fa86a
.text segment byte public use32 'CODE'
sub_6fa840:
push esi
mov esi, dword ptr [esp + 8]
or eax, 0FFFFFFFFh
xor ecx, ecx
mov edx, offset unk_c3ab00
nop
loc_6fa850:
cmp esi, edx
je short loc_6fa86a
inc ecx
add edx, 040h
cmp ecx, 040h
jl short loc_6fa850
imul eax, eax, 094h
add eax, offset _ZN18CScripted2dEffects14ms_effectPairsE
pop esi
ret
loc_6fa86a:
mov eax, ecx
imul eax, eax, 094h
add eax, offset _ZN18CScripted2dEffects14ms_effectPairsE
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
