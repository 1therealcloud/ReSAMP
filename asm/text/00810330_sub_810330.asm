.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_810330
public loc_81037d
public loc_810381
public loc_810397
public loc_8103ab
public loc_8103af
public loc_8103b8
public loc_8103bf
.text segment byte public use32 'CODE'
sub_810330:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push ebx
mov ebx, dword ptr [esp + 01Ch]
push ebp
mov ebp, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esp + 01Ch]
mov dword ptr [esi], 0
mov dword ptr [edi], 0
mov dword ptr [eax], 0
mov dword ptr [ecx], 0
mov dword ptr [ebx], 0FFFFFFFFh
mov dword ptr [ebp], 0FFFFFFFFh
mov ecx, dword ptr [edx]
test ecx, ecx
je short loc_8103bf
jmp short loc_810381
loc_81037d:
mov eax, dword ptr [esp + 020h]
loc_810381:
test byte ptr [ecx + 010h], 1
je short loc_810397
mov edx, dword ptr [ecx + 0Ch]
add dword ptr [esi], edx
mov edx, dword ptr [ecx + 0Ch]
cmp edx, dword ptr [ebx]
jae short loc_8103af
mov dword ptr [ebx], edx
jmp short loc_8103af
loc_810397:
mov eax, dword ptr [ecx + 0Ch]
mov edx, dword ptr [edi]
add edx, eax
mov dword ptr [edi], edx
mov edx, dword ptr [ecx + 0Ch]
cmp edx, dword ptr [ebp]
jae short loc_8103ab
mov dword ptr [ebp], edx
loc_8103ab:
mov eax, dword ptr [esp + 024h]
loc_8103af:
mov edx, dword ptr [ecx + 0Ch]
cmp edx, dword ptr [eax]
jbe short loc_8103b8
mov dword ptr [eax], edx
loc_8103b8:
mov ecx, dword ptr [ecx + 4]
test ecx, ecx
jne short loc_81037d
loc_8103bf:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
