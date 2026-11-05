.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d52d0
public loc_7d5383
.text segment byte public use32 'CODE'
sub_7d52d0:
mov eax, dword ptr [esp + 4]
push ebp
push esi
push edi
test eax, eax
je near ptr loc_7d5383
mov eax, dword ptr [esp + 014h]
test eax, eax
je near ptr loc_7d5383
mov ecx, dword ptr [eax + 8]
test ch, 4
je near ptr loc_7d5383
mov edx, dword ptr [esp + 018h]
test edx, edx
je near ptr loc_7d5383
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
je short loc_7d5383
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
je short loc_7d5383
mov ebp, dword ptr [esp + 024h]
test ebp, ebp
je short loc_7d5383
mov edi, dword ptr [esp + 028h]
test edi, edi
je short loc_7d5383
mov esi, dword ptr [esp + 02Ch]
test esi, esi
je short loc_7d5383
mov ecx, dword ptr [esp + 030h]
test ecx, ecx
je short loc_7d5383
push ebx
mov ebx, dword ptr [eax + 0A0h]
mov dword ptr [edx], ebx
mov ebx, dword ptr [esp + 020h]
mov edx, dword ptr [eax + 0A4h]
mov dword ptr [ebx], edx
mov ebx, dword ptr [esp + 024h]
mov edx, dword ptr [eax + 0A8h]
mov dword ptr [ebx], edx
xor edx, edx
mov dl, byte ptr [eax + 0B4h]
pop ebx
mov dword ptr [ebp], edx
xor edx, edx
mov dl, byte ptr [eax + 0B5h]
mov dword ptr [edi], edx
mov edx, dword ptr [eax + 0ACh]
mov dword ptr [esi], edx
mov eax, dword ptr [eax + 0B0h]
pop edi
mov dword ptr [ecx], eax
pop esi
mov eax, 0400h
pop ebp
ret
loc_7d5383:
pop edi
pop esi
xor eax, eax
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
