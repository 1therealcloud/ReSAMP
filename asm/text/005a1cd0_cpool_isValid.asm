.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public cpool_isValid
public loc_5a1d00
.text segment byte public use32 'CODE'
cpool_isValid:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
sub edx, eax
mov eax, 013E22CBDh
imul edx
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
js short loc_5a1d00
cmp edx, dword ptr [ecx + 8]
jge short loc_5a1d00
mov ecx, dword ptr [ecx + 4]
mov al, byte ptr [edx + ecx*1]
shr al, 7
not al
and al, 1
ret 4
loc_5a1d00:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
