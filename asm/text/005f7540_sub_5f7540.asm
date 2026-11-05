.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f7540
public loc_5f7550
public loc_5f7562
public loc_5f758f
public loc_5f75b5
public loc_5f75cd
.text segment byte public use32 'CODE'
sub_5f7540:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [esp + 010h]
push edi
xor eax, eax
mov ecx, esi
mov edi, edi
loc_5f7550:
cmp dword ptr [ecx], edx
je short loc_5f7562
inc eax
add ecx, 014h
cmp eax, 8
jl short loc_5f7550
pop edi
pop esi
ret 014h
loc_5f7562:
mov edi, dword ptr [esp + 010h]
lea eax, [eax + eax*4]
mov ecx, dword ptr [esi + eax*4 + 4]
test ecx, ecx
lea esi, [esi + eax*4]
push ebx
je short loc_5f75b5
mov al, byte ptr [esp + 020h]
test al, al
jne short loc_5f758f
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov ebx, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp ebx, eax
je short loc_5f75b5
loc_5f758f:
mov edx, dword ptr [edi]
mov ebx, dword ptr [esi + 4]
mov ecx, edi
call dword ptr [edx + 4]
test ebx, ebx
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 8], eax
je short loc_5f75cd
mov edx, dword ptr [ebx]
push 1
mov ecx, ebx
call dword ptr [edx]
pop ebx
pop edi
pop esi
ret 014h
loc_5f75b5:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_5f75cd
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
loc_5f75cd:
pop ebx
pop edi
pop esi
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
