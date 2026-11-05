.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_50ae60
public loc_50ae82
.text segment byte public use32 'CODE'
sub_50ae60:
movzx eax, byte ptr [ecx + 059h]
imul eax, eax, 0238h
add eax, ecx
cmp word ptr [eax + 0180h], 010h
jne short loc_50ae82
cmp dword ptr [eax + 019Ch], 3
je short loc_50ae82
mov al, 1
ret
loc_50ae82:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
