.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_6d3ae0
public loc_6d3af5
public loc_6d3b04
public loc_6d3b09
public loc_6d3b15
public loc_6d3b24
public loc_6d3b27
.text segment byte public use32 'CODE'
sub_6d3ae0:
mov eax, dword ptr [ecx + 0594h]
push ebx
push esi
xor esi, esi
test eax, eax
jne short loc_6d3af5
mov esi, 6
jmp short loc_6d3b09
loc_6d3af5:
cmp eax, 9
je short loc_6d3b04
cmp eax, 0Ah
je short loc_6d3b04
cmp eax, 2
jne short loc_6d3b09
loc_6d3b04:
mov esi, 2
loc_6d3b09:
xor eax, eax
test esi, esi
jle short loc_6d3b24
mov dl, byte ptr [ecx + 051Bh]
loc_6d3b15:
mov bl, 1
mov ecx, eax
shl bl, cl
db 084h,0DAh ; test dl, bl
je short loc_6d3b27
inc eax
cmp eax, esi
jl short loc_6d3b15
loc_6d3b24:
or eax, 0FFFFFFFFh
loc_6d3b27:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
