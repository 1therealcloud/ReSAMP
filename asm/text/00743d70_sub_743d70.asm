.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c8a8b8:byte
extern unk_c8a8ba:byte
extern unk_c8a8bc:byte
extern unk_c8a8be:byte
public sub_743d70
public loc_743d91
public loc_743d9e
public loc_743dd7
public loc_743dda
public loc_743dee
.text segment byte public use32 'CODE'
sub_743d70:
mov eax, dword ptr [ecx + 018h]
mov edx, eax
shr edx, 0Ch
test dl, 1
je short loc_743d91
shr eax, 0Bh
and al, 1
neg al
sbb eax, eax
and eax, 03E8h
add eax, 03E8h
ret
loc_743d91:
shr eax, 0Fh
test al, 1
je short loc_743d9e
mov eax, 03E8h
ret
loc_743d9e:
movsx ecx, word ptr [ecx + 06Ch]
lea ecx, [ecx + ecx*2]
shl ecx, 3
movzx edx, word ptr [ecx + unk_c8a8b8]
mov eax, 0190h
add edx, 064h
cmp edx, eax
jg short loc_743dd7
movzx edx, word ptr [ecx + unk_c8a8bc]
add edx, 064h
cmp edx, eax
jg short loc_743dd7
movzx edx, word ptr [ecx + unk_c8a8ba]
add edx, 064h
cmp edx, eax
jle short loc_743dda
loc_743dd7:
mov eax, edx
ret
loc_743dda:
movzx ecx, word ptr [ecx + unk_c8a8be]
add ecx, 064h
cmp ecx, 0190h
jle short loc_743dee
mov eax, ecx
loc_743dee:
ret
db 090h
.text ends
end
