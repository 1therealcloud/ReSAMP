.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpTriStripEdgeFindNext
public loc_75c2a4
public loc_75c2c8
public loc_75c2db
public loc_75c2e8
public loc_75c2f7
public loc_75c307
public loc_75c316
public loc_75c31f
public loc_75c326
.text segment byte public use32 'CODE'
__rpTriStripEdgeFindNext:
mov eax, dword ptr [esp + 8]
push ebx
mov bx, word ptr [esp + 010h]
push ebp
push esi
lea esi, [eax + 01Ch]
push edi
xor edx, edx
mov edi, esi
loc_75c2a4:
mov eax, dword ptr [edi]
mov ecx, dword ptr [esp + 014h]
cmp ecx, eax
je short loc_75c2db
cmp bx, word ptr [eax + 018h]
je short loc_75c2db
cmp bx, word ptr [eax + 01Ah]
je short loc_75c2db
mov ecx, dword ptr [eax + 010h]
mov ebp, dword ptr [esp + 018h]
cmp ebp, ecx
jne short loc_75c2c8
mov ecx, dword ptr [eax + 014h]
loc_75c2c8:
test ecx, ecx
je short loc_75c2db
mov ebp, dword ptr [esp + 020h]
cmp ebp, dword ptr [ecx + 030h]
je short loc_75c2db
cmp dword ptr [ecx + 010h], 0
jne short loc_75c2e8
loc_75c2db:
inc edx
add edi, 4
cmp edx, 3
jb short loc_75c2a4
mov ebp, dword ptr [esp + 020h]
loc_75c2e8:
cmp edx, 3
jne short loc_75c326
mov edi, dword ptr [esp + 014h]
mov ebx, dword ptr [esp + 018h]
xor edx, edx
loc_75c2f7:
mov eax, dword ptr [esi]
cmp edi, eax
je short loc_75c316
mov ecx, dword ptr [eax + 010h]
cmp ebx, ecx
jne short loc_75c307
mov ecx, dword ptr [eax + 014h]
loc_75c307:
test ecx, ecx
je short loc_75c316
cmp ebp, dword ptr [ecx + 030h]
je short loc_75c316
cmp dword ptr [ecx + 010h], 0
jne short loc_75c31f
loc_75c316:
inc edx
add esi, 4
cmp edx, 3
jb short loc_75c2f7
loc_75c31f:
cmp edx, 3
jne short loc_75c326
xor eax, eax
loc_75c326:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
