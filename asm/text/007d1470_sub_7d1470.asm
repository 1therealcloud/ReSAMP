.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1470
public loc_7d148c
public loc_7d1497
.text segment byte public use32 'CODE'
sub_7d1470:
mov ecx, dword ptr [esp + 4]
cmp byte ptr [ecx + 9], 1
jne short loc_7d1497
mov al, byte ptr [ecx + 8]
test al, al
jne short loc_7d1497
mov ecx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 8]
test ecx, ecx
jbe short loc_7d1497
loc_7d148c:
mov dl, byte ptr [eax]
inc eax
not dl
mov byte ptr [eax - 1], dl
dec ecx
jne short loc_7d148c
loc_7d1497:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
