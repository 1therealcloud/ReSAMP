.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f75e0
public loc_5f761a
public loc_5f7640
public loc_5f7658
.text segment byte public use32 'CODE'
sub_5f75e0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 0Ch]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push esi
lea eax, [eax + eax*4]
lea esi, [ecx + eax*4]
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
je short loc_5f7640
mov al, byte ptr [esp + 020h]
test al, al
jne short loc_5f761a
mov edx, dword ptr [ebx]
push ebp
mov ecx, ebx
call dword ptr [edx + 010h]
mov ebp, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, ebp
pop ebp
je short loc_5f7640
loc_5f761a:
mov edx, dword ptr [ebx]
mov edi, dword ptr [esi + 4]
mov ecx, ebx
call dword ptr [edx + 4]
test edi, edi
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 8], eax
je short loc_5f7658
mov edx, dword ptr [edi]
push 1
mov ecx, edi
call dword ptr [edx]
pop edi
pop esi
pop ebx
ret 014h
loc_5f7640:
mov eax, dword ptr [esi + 4]
test eax, eax
jne short loc_5f7658
mov eax, dword ptr [ebx]
mov ecx, ebx
call dword ptr [eax + 4]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 8], ecx
loc_5f7658:
pop edi
pop esi
pop ebx
ret 014h
db 090h,090h
.text ends
end
