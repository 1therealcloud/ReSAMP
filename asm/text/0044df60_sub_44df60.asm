.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96eac0:byte
extern unk_96ef80:byte
public sub_44df60
public loc_44df78
public loc_44df7c
public loc_44df88
public loc_44df8c
public loc_44df9c
.text segment byte public use32 'CODE'
sub_44df60:
push edi
mov edi, dword ptr ds:[unk_96ef80]
xor edx, edx
test edi, edi
jle short loc_44df9c
push ebx
push esi
mov esi, dword ptr [esp + 010h]
mov ecx, offset unk_96eac0
loc_44df78:
xor eax, eax
lea ebx, [ebx]
loc_44df7c:
cmp edx, esi
je short loc_44df88
movsx ebx, byte ptr [eax + ecx*1]
cmp ebx, esi
jne short loc_44df8c
loc_44df88:
mov byte ptr [eax + ecx*1], 0FFh
loc_44df8c:
inc eax
cmp eax, 6
jl short loc_44df7c
inc edx
add ecx, 6
cmp edx, edi
jl short loc_44df78
pop esi
pop ebx
loc_44df9c:
pop edi
ret 4
jmp dword ptr [edx]
db 0EBh,06Bh ; jmp 0x44e00f
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
