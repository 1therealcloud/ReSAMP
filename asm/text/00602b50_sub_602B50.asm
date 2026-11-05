.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_602B50
public loc_602b60
public loc_602b72
.text segment byte public use32 'CODE'
_sub_602B50:
mov edx, dword ptr [esp + 4]
imul edx, edx, 03Ch
add edx, ecx
xor al, al
xor ecx, ecx
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_602b60:
cmp dword ptr [edx + ecx*4], 0C8h
jne short loc_602b72
inc ecx
cmp ecx, 6
jl short loc_602b60
ret 4
loc_602b72:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
