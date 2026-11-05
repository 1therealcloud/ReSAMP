.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_594920
public loc_594932
public loc_594950
public loc_594958
public loc_59495e
.text segment byte public use32 'CODE'
sub_594920:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
push edi
xor eax, eax
lea esi, [ecx + 010h]
mov edi, 8
loc_594932:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_59495e
movsx edx, byte ptr [ecx + 040Dh]
test edx, edx
jle short loc_59495e
add ecx, 0590h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_594950:
movsx ebp, byte ptr [ecx]
cmp ebp, ebx
jne short loc_594958
inc eax
loc_594958:
add ecx, 020h
dec edx
jne short loc_594950
loc_59495e:
add esi, 4
dec edi
jne short loc_594932
pop edi
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
