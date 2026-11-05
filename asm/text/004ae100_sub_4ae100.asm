.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4ae100
public loc_4ae134
public loc_4ae136
public loc_4ae169
public loc_4ae16b
public loc_4ae177
public loc_4ae183
.text segment byte public use32 'CODE'
sub_4ae100:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax + 4]
cmp eax, 036h
je short loc_4ae134
cmp eax, 037h
je short loc_4ae134
cmp eax, 039h
je short loc_4ae134
cmp eax, 047h
je short loc_4ae134
cmp eax, 04Ch
je short loc_4ae134
cmp eax, 7
je short loc_4ae134
cmp eax, 04Dh
je short loc_4ae134
xor bl, bl
jmp short loc_4ae136
loc_4ae134:
mov bl, 1
loc_4ae136:
mov edi, dword ptr [esp + 010h]
mov ecx, dword ptr [edi + 010h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
cmp eax, 036h
je short loc_4ae169
cmp eax, 037h
je short loc_4ae169
cmp eax, 039h
je short loc_4ae169
cmp eax, 047h
je short loc_4ae169
cmp eax, 04Ch
je short loc_4ae169
cmp eax, 7
je short loc_4ae169
cmp eax, 04Dh
je short loc_4ae169
xor al, al
jmp short loc_4ae16b
loc_4ae169:
mov al, 1
loc_4ae16b:
test bl, bl
je short loc_4ae177
pop edi
pop esi
mov al, 1
pop ebx
ret 4
loc_4ae177:
test al, al
je short loc_4ae183
pop edi
pop esi
xor al, al
pop ebx
ret 4
loc_4ae183:
mov edx, dword ptr [edi + 010h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [ecx]
pop edi
pop esi
pop ebx
mov dword ptr [esp + 4], edx
jmp dword ptr [eax + 02Ch]
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
