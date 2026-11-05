.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5E4690
public loc_5e46c0
.text segment byte public use32 'CODE'
_sub_5E4690:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
sub edx, eax
mov eax, 041EE7CA7h
imul edx
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_5e46c0
cmp edx, dword ptr [ecx + 8]
jge short loc_5e46c0
mov ecx, dword ptr [ecx + 4]
mov al, byte ptr [edx + ecx*1]
shr al, 7
not al
and al, 1
ret 4
loc_5e46c0:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
