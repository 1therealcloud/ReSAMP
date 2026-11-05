.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_86FAC8__m18
public loc_66452f
public loc_664540
public loc_664547
public loc_664569
public loc_664581
.text segment byte public use32 'CODE'
CTask_86FAC8__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 2
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
push edi
jne short loc_664547
mov edx, dword ptr [esp + 014h]
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx]
push edx
push 2
push edi
call dword ptr [eax + 018h]
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_66452f
and byte ptr [eax + 042Eh], 0FEh
loc_66452f:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_664540
mov eax, dword ptr [ecx]
push 0
push 2
push edi
call dword ptr [eax + 018h]
loc_664540:
pop edi
mov al, 1
pop esi
ret 0Ch
loc_664547:
mov edi, dword ptr [esp + 014h]
mov edx, dword ptr [ecx]
push edi
mov edi, dword ptr [esp + 010h]
push eax
push edi
call dword ptr [edx + 018h]
test al, al
je short loc_664581
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_664569
and byte ptr [eax + 042Eh], 0FEh
loc_664569:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_664540
mov eax, dword ptr [ecx]
push 0
push 2
push edi
call dword ptr [eax + 018h]
pop edi
mov al, 1
pop esi
ret 0Ch
loc_664581:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
