.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_509dc0
public loc_509de7
.text segment byte public use32 'CODE'
sub_509dc0:
mov eax, dword ptr [ecx + 021Ch]
test eax, eax
je short loc_509de7
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_509de7
movsx edx, byte ptr [eax + 0718h]
imul edx, edx, 01Ch
mov al, byte ptr [edx + eax*1 + 05B4h]
ret
loc_509de7:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
