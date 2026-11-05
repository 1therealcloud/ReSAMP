.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96eac0:byte
public _sub_44DFB0
public loc_44dfc0
public loc_44dfd1
public loc_44dfe5
public loc_44dfef
.text segment byte public use32 'CODE'
_sub_44DFB0:
mov dl, byte ptr [esp + 4]
push ebx
push esi
movsx esi, byte ptr [esp + 010h]
xor eax, eax
lea ecx, [esi + esi*2]
loc_44dfc0:
cmp byte ptr [eax + ecx*2 + unk_96eac0], dl
je short loc_44dfef
inc eax
cmp eax, 6
jl short loc_44dfc0
xor eax, eax
loc_44dfd1:
mov bl, byte ptr [eax + ecx*2 + unk_96eac0]
test bl, bl
jl short loc_44dfe5
inc eax
cmp eax, 6
jl short loc_44dfd1
pop esi
pop ebx
ret
loc_44dfe5:
lea ecx, [esi + esi*2]
mov byte ptr [eax + ecx*2 + unk_96eac0], dl
loc_44dfef:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
