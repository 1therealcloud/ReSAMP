.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86D918__m18
public loc_6212da
public loc_6212e2
public loc_6212e7
.text segment byte public use32 'CODE'
CTask_86D918__m18:
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp ebx, 1
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, ecx
jne short loc_6212e2
test esi, esi
je short loc_6212e7
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 01Fh
jne short loc_6212e7
mov ecx, dword ptr [esi + 014h]
cmp ecx, dword ptr [edi + 0Ch]
jne short loc_6212e7
loc_6212da:
pop edi
pop esi
xor al, al
pop ebx
ret 0Ch
loc_6212e2:
cmp ebx, 2
jne short loc_6212da
loc_6212e7:
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [ecx]
push esi
push ebx
push eax
call dword ptr [edx + 018h]
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
