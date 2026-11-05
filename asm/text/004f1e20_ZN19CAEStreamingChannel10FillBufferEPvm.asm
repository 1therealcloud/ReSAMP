.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN19CAEStreamingChannel10FillBufferEPvm
public loc_4f1e50
public loc_4f1e7c
public loc_4f1eb5
public loc_4f1ede
public loc_4f1f01
public loc_4f1f0b
public loc_4f1f20
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel10FillBufferEPvm:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov ebx, ecx
mov ecx, dword ptr [ebx + 06006Ch]
mov eax, dword ptr [ecx]
push ebp
push edi
call dword ptr [eax + 4]
mov esi, eax
cmp esi, ebp
jae near ptr loc_4f1f0b
mov al, byte ptr [ebx + 061h]
test al, al
je short loc_4f1e7c
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4f1e50:
mov ecx, dword ptr [ebx + 06006Ch]
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx + 010h]
mov ecx, dword ptr [ebx + 06006Ch]
mov eax, dword ptr [ecx]
mov edx, ebp
sub edx, esi
push edx
lea edx, [esi + edi*1]
push edx
call dword ptr [eax + 4]
add esi, eax
cmp esi, ebp
jb short loc_4f1e50
jmp near ptr loc_4f1f0b
loc_4f1e7c:
mov ecx, dword ptr [ebx + 060070h]
test ecx, ecx
je short loc_4f1f01
mov eax, dword ptr [ecx]
mov edi, dword ptr [ebx + 06006Ch]
call dword ptr [eax + 014h]
mov edx, dword ptr [edi]
mov ecx, edi
mov dword ptr [esp + 018h], eax
call dword ptr [edx + 014h]
mov ecx, dword ptr [esp + 018h]
cmp eax, ecx
jne short loc_4f1ede
mov ecx, dword ptr [ebx + 06006Ch]
test ecx, ecx
je short loc_4f1eb5
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax + 018h]
loc_4f1eb5:
mov ecx, dword ptr [ebx + 060070h]
mov eax, dword ptr [esp + 014h]
sub ebp, esi
push ebp
add eax, esi
mov dword ptr [ebx + 06006Ch], ecx
mov dword ptr [ebx + 060070h], 0
mov edx, dword ptr [ecx]
push eax
call dword ptr [edx + 4]
add esi, eax
jmp short loc_4f1f0b
loc_4f1ede:
mov edx, dword ptr [esp + 014h]
mov ecx, ebp
sub ecx, esi
lea edi, [esi + edx*1]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov esi, ebp
mov byte ptr [ebx + 063h], 1
jmp short loc_4f1f0b
loc_4f1f01:
mov dword ptr [ebx + 060074h], 0FFFFFFFCh
loc_4f1f0b:
mov ecx, dword ptr [ebx + 06006Ch]
test ecx, ecx
je short loc_4f1f20
mov eax, dword ptr [ecx]
call dword ptr [eax + 0Ch]
mov dword ptr [ebx + 060078h], eax
loc_4f1f20:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
