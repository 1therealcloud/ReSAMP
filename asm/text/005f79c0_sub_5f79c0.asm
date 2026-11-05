.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f79c0
public loc_5f79d3
public loc_5f79dc
public loc_5f79e8
public loc_5f79ee
.text segment byte public use32 'CODE'
sub_5f79c0:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 014h]
add esi, 4
mov ebx, 8
loc_5f79d3:
test edi, edi
je short loc_5f79dc
cmp dword ptr [esi - 4], edi
jne short loc_5f79ee
loc_5f79dc:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5f79e8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5f79e8:
mov dword ptr [esi], 0
loc_5f79ee:
add esi, 014h
dec ebx
jne short loc_5f79d3
pop edi
pop esi
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
