.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17898:byte
extern unk_c17900:byte
public sub_632e00
public loc_632e19
public loc_632e20
public loc_632e30
public loc_632e3f
public loc_632e4a
public loc_632e4c
.text segment byte public use32 'CODE'
sub_632e00:
mov cl, byte ptr [esp + 4]
push ebx
or eax, 0FFFFFFFFh
test cl, cl
push esi
je short loc_632e19
mov edx, 020h
mov esi, 040h
jmp short loc_632e20
loc_632e19:
xor edx, edx
mov esi, 020h
loc_632e20:
cmp edx, esi
mov ecx, edx
jge short loc_632e4c
shl edx, 6
add edx, offset unk_c17900
nop
loc_632e30:
mov bl, byte ptr [ecx + unk_c17898]
test bl, bl
jne short loc_632e3f
cmp dword ptr [edx], 0
je short loc_632e4a
loc_632e3f:
inc ecx
add edx, 040h
cmp ecx, esi
jl short loc_632e30
pop esi
pop ebx
ret
loc_632e4a:
mov eax, ecx
loc_632e4c:
pop esi
pop ebx
ret
db 090h
.text ends
end
