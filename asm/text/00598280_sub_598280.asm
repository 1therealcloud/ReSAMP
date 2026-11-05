.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_598280
public loc_598290
public loc_59829f
public loc_5982a4
.text segment byte public use32 'CODE'
sub_598280:
mov eax, dword ptr [ecx + 0428Ch]
test eax, eax
je short loc_59829f
mov ecx, dword ptr [esp + 4]
mov edi, edi
loc_598290:
movsx edx, byte ptr [eax + 0Eh]
cmp edx, ecx
je short loc_5982a4
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_598290
loc_59829f:
xor al, al
ret 4
loc_5982a4:
mov al, 1
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
