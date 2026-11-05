.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c926f8:byte
extern unk_c926fc:byte
extern unk_c92700:byte
extern unk_c92704:byte
extern unk_c92708:byte
extern unk_c94af8:byte
extern unk_c94afc:byte
extern unk_c94b00:byte
extern unk_c94b04:byte
extern unk_c94b10:byte
extern unk_c94b14:byte
extern unk_c94b1c:byte
extern unk_c94b20:byte
extern unk_c94b24:byte
extern unk_c94bf8:byte
extern unk_c94bfc:byte
extern unk_c94c00:byte
extern unk_c94c04:byte
extern unk_c9bfc4:byte
extern unk_c9bfc8:byte
extern unk_c9bfec:byte
extern unk_c9bffc:byte
public __rpD3D9VertexShaderCacheOpen
public loc_760d82
public loc_760d9d
public loc_760d9e
public loc_760dc0
public loc_760ddf
.text segment byte public use32 'CODE'
__rpD3D9VertexShaderCacheOpen:
or eax, 0FFFFFFFFh
push edi
mov dword ptr ds:[unk_c926f8], eax
mov ecx, 040h
mov dword ptr ds:[unk_c926fc], eax
mov edi, offset unk_c94af8
mov dword ptr ds:[unk_c92700], eax
xor edx, edx
mov dword ptr ds:[unk_c92704], eax
mov dword ptr ds:[unk_c94bf8], edx
mov dword ptr ds:[unk_c92708], eax
xor eax, eax
rep stosd
mov eax, 2
mov ecx, 4
mov dword ptr ds:[unk_c94afc], eax
mov dword ptr ds:[unk_c94b00], eax
mov dword ptr ds:[unk_c94b10], eax
mov dword ptr ds:[unk_c94b14], eax
mov dword ptr ds:[unk_c94b1c], eax
mov eax, dword ptr ds:[unk_c9bfc4]
and eax, 0FFFFh
mov dword ptr ds:[unk_c94bfc], offset unk_c926f8
cmp eax, 0300h
mov dword ptr ds:[unk_c94b04], ecx
mov dword ptr ds:[unk_c94b20], ecx
mov dword ptr ds:[unk_c94b24], 6
pop edi
jb short loc_760d9e
mov dword ptr ds:[unk_c94c00], 019h
loc_760d82:
mov eax, dword ptr ds:[unk_c9bfc8]
cmp eax, 0100h
mov dword ptr ds:[unk_c94c04], eax
jb short loc_760d9d
mov dword ptr ds:[unk_c94c04], 0100h
loc_760d9d:
ret
loc_760d9e:
cmp eax, 0200h
jb short loc_760dc0
mov eax, dword ptr ds:[unk_c9bffc]
xor ecx, ecx
cmp eax, edx
setle cl
dec ecx
and ecx, 5
add ecx, 014h
mov dword ptr ds:[unk_c94c00], ecx
jmp short loc_760d82
loc_760dc0:
cmp eax, 0100h
jb short loc_760ddf
mov eax, dword ptr ds:[unk_c9bfec]
mov dword ptr ds:[unk_c94c00], 0Ah
and al, 0C1h
mov dword ptr ds:[unk_c9bfec], eax
jmp short loc_760d82
loc_760ddf:
mov dword ptr ds:[unk_c94c00], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
