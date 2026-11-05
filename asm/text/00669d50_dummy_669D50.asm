.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_669D50
public loc_669d7c
public loc_669d92
.text segment byte public use32 'CODE'
dummy_669D50:
mov eax, dword ptr [esp + 4]
mov dx, word ptr [ecx + 018h]
cmp dx, word ptr [eax + 018h]
jne short loc_669d7c
mov dx, word ptr [ecx + 01Ah]
cmp dx, word ptr [eax + 01Ah]
jne short loc_669d7c
mov dx, word ptr [ecx + 01Ch]
cmp dx, word ptr [eax + 01Ch]
jne short loc_669d7c
mov dx, word ptr [ecx + 01Eh]
cmp dx, word ptr [eax + 01Eh]
je short loc_669d92
loc_669d7c:
mov edx, dword ptr [eax + 018h]
mov dword ptr [ecx + 018h], edx
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [ecx + 01Ch], edx
mov al, byte ptr [eax + 010h]
mov byte ptr [ecx + 010h], al
or byte ptr [ecx + 024h], 4
loc_669d92:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
