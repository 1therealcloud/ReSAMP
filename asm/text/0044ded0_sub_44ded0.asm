.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96eac0:byte
extern unk_96eac1:byte
public sub_44ded0
public loc_44dee6
public loc_44def7
public loc_44df13
public loc_44df24
.text segment byte public use32 'CODE'
sub_44ded0:
push ebx
mov ebx, dword ptr [esp + 8]
lea eax, [ebx + ebx*2]
shl eax, 1
mov dl, byte ptr [eax + unk_96eac0]
xor ecx, ecx
test dl, dl
jl short loc_44def7
loc_44dee6:
cmp ecx, 6
jge short loc_44def7
mov dl, byte ptr [ecx + eax*1 + unk_96eac1]
inc ecx
test dl, dl
jge short loc_44dee6
loc_44def7:
mov edx, dword ptr [esp + 0Ch]
mov byte ptr [ecx + eax*1 + unk_96eac0], dl
lea eax, [edx + edx*2]
shl eax, 1
mov dl, byte ptr [eax + unk_96eac0]
xor ecx, ecx
test dl, dl
jl short loc_44df24
loc_44df13:
cmp ecx, 6
jge short loc_44df24
mov dl, byte ptr [ecx + eax*1 + unk_96eac1]
inc ecx
test dl, dl
jge short loc_44df13
loc_44df24:
mov byte ptr [ecx + eax*1 + unk_96eac0], bl
pop ebx
ret 8
db 090h
.text ends
end
