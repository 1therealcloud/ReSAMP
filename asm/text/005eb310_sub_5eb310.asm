.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5eb310
public loc_5eb323
public loc_5eb32b
public loc_5eb332
.text segment byte public use32 'CODE'
sub_5eb310:
mov eax, dword ptr [esp + 8]
test eax, eax
jbe short loc_5eb332
mov edx, dword ptr [esp + 0Ch]
mov ecx, eax
mov eax, dword ptr [esp + 4]
push esi
loc_5eb323:
test eax, eax
je short loc_5eb32b
mov esi, dword ptr [edx]
mov dword ptr [eax], esi
loc_5eb32b:
add eax, 4
dec ecx
jne short loc_5eb323
pop esi
loc_5eb332:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
