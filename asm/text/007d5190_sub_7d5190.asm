.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aWidthTooLargeF:byte
extern sub_7d3510:near
public sub_7d5190
public loc_7d5203
public loc_7d5212
public loc_7d5221
public loc_7d522f
public loc_7d5237
public loc_7d523d
public loc_7d5264
public loc_7d526e
.text segment byte public use32 'CODE'
sub_7d5190:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
test ebx, ebx
push edi
je near ptr loc_7d526e
mov eax, dword ptr [esp + 018h]
test eax, eax
je near ptr loc_7d526e
mov ebp, dword ptr [esp + 01Ch]
test ebp, ebp
je near ptr loc_7d526e
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
je near ptr loc_7d526e
mov edi, dword ptr [esp + 024h]
test edi, edi
je near ptr loc_7d526e
mov esi, dword ptr [esp + 028h]
test esi, esi
je near ptr loc_7d526e
mov edx, dword ptr [eax]
mov dword ptr [ebp], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx], edx
xor ecx, ecx
mov cl, byte ptr [eax + 018h]
xor edx, edx
mov dword ptr [edi], ecx
mov ecx, dword ptr [esp + 030h]
mov dl, byte ptr [eax + 019h]
test ecx, ecx
mov dword ptr [esi], edx
je short loc_7d5203
xor edx, edx
mov dl, byte ptr [eax + 01Ah]
mov dword ptr [ecx], edx
loc_7d5203:
mov ecx, dword ptr [esp + 034h]
test ecx, ecx
je short loc_7d5212
xor edx, edx
mov dl, byte ptr [eax + 01Bh]
mov dword ptr [ecx], edx
loc_7d5212:
mov ecx, dword ptr [esp + 02Ch]
test ecx, ecx
je short loc_7d5221
xor edx, edx
mov dl, byte ptr [eax + 01Ch]
mov dword ptr [ecx], edx
loc_7d5221:
mov ecx, dword ptr [esi]
cmp ecx, 3
jne short loc_7d522f
mov eax, 1
jmp short loc_7d5237
loc_7d522f:
movsx eax, cl
and eax, 2
or al, 1
loc_7d5237:
test cl, 4
je short loc_7d523d
inc eax
loc_7d523d:
mov ecx, dword ptr [edi]
xor edx, edx
imul ecx, eax
add ecx, 7
mov eax, 07FFFFFFFh
sar ecx, 3
div ecx
cmp dword ptr [ebp], eax
jbe short loc_7d5264
push offset aWidthTooLargeF
push ebx
call near ptr sub_7d3510
add esp, 8
loc_7d5264:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
loc_7d526e:
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
