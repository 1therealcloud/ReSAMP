.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5D56F0
public loc_5d5724
.text segment byte public use32 'CODE'
_sub_5D56F0:
mov edx, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 8]
sub esi, edx
mov eax, 088888889h
imul esi
add edx, esi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
pop esi
js short loc_5d5724
cmp edx, dword ptr [ecx + 8]
jge short loc_5d5724
mov ecx, dword ptr [ecx + 4]
mov al, byte ptr [edx + ecx*1]
shr al, 7
not al
and al, 1
ret 4
loc_5d5724:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
