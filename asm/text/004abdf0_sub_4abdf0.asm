.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c17154:byte
public sub_4abdf0
public loc_4abe29
.text segment byte public use32 'CODE'
sub_4abdf0:
mov eax, ecx
mov cl, byte ptr [eax + 025h]
cmp cl, 2
jg short loc_4abe29
movsx eax, byte ptr [eax + 024h]
add eax, -4
xor edx, edx
test eax, eax
setl dl
dec edx
and eax, edx
imul eax, eax, 088h
movzx eax, word ptr [eax + unk_c17154]
mov edx, 01000h
shl edx, cl
db 085h,0C2h ; test edx, eax
je short loc_4abe29
mov eax, 1
ret
loc_4abe29:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
