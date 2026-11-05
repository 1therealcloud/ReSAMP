.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_50aed0
public loc_50aef2
.text segment byte public use32 'CODE'
sub_50aed0:
movzx eax, byte ptr [ecx + 059h]
imul eax, eax, 0238h
add eax, ecx
cmp word ptr [eax + 0180h], 010h
jne short loc_50aef2
cmp dword ptr [eax + 019Ch], 3
jne short loc_50aef2
mov al, 1
ret
loc_50aef2:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
