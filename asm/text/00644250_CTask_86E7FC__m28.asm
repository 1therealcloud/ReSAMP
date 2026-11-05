.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_640f30:near
public CTask_86E7FC__m28
public loc_644281
public loc_6442c1
.text segment byte public use32 'CODE'
CTask_86E7FC__m28:
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
mov ebx, ecx
call dword ptr [eax + 010h]
cmp eax, 02BDh
jne short loc_6442c1
mov al, byte ptr [esi + 018h]
test al, al
je short loc_6442c1
mov al, byte ptr [esi + 019h]
test al, al
je short loc_644281
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], ecx
mov byte ptr [esi + 019h], 0
loc_644281:
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 014h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, eax
cmp edi, edx
sbb al, al
inc al
test al, al
je short loc_6442c1
mov ecx, dword ptr [esi + 8]
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
je short loc_6442c1
push edi
push 0CAh
mov ecx, esi
call near ptr sub_640f30
pop edi
pop esi
pop ebx
ret 4
loc_6442c1:
pop edi
pop esi
mov eax, ebx
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
