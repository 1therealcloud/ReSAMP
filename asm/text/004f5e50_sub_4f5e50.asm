.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8cbcbc:byte
extern unk_8cbcc0:byte
public sub_4f5e50
public loc_4f5e6a
public loc_4f5e6d
.text segment byte public use32 'CODE'
sub_4f5e50:
xor eax, eax
mov ax, word ptr [ecx + 014Ch]
cmp ax, word ptr ds:[unk_8cbcc0]
jge short loc_4f5e6d
inc eax
mov word ptr [ecx + 014Ch], ax
loc_4f5e6a:
xor al, al
ret
loc_4f5e6d:
mov dx, word ptr [ecx + 0148h]
test dx, dx
jl short loc_4f5e6a
cmp word ptr [ecx + 014Ah], 0
jl short loc_4f5e6a
mov eax, dword ptr [ecx + 0108h]
test eax, eax
je short loc_4f5e6a
movsx eax, word ptr [eax + 070h]
push esi
movsx esi, word ptr ds:[unk_8cbcbc]
movsx edx, dx
sub eax, esi
cmp edx, eax
pop esi
jle short loc_4f5e6a
mov word ptr [ecx + 014Ch], 0
mov al, 1
ret
db 090h
.text ends
end
