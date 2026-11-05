.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_697b70:near
public CTaskComplexReactToGunAimedAt__m28
public loc_69856d
public loc_698599
public loc_6985c7
.text segment byte public use32 'CODE'
CTaskComplexReactToGunAimedAt__m28:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_69856d
mov eax, dword ptr [esp + 8]
push eax
push 0516h
call near ptr sub_697b70
pop esi
ret 4
loc_69856d:
push edi
mov edi, dword ptr [esi + 8]
mov edx, dword ptr [edi]
mov ecx, edi
call dword ptr [edx + 010h]
cmp eax, 0390h
jne short loc_6985c7
mov al, byte ptr [esi + 018h]
test al, al
je short loc_6985c7
mov al, byte ptr [esi + 019h]
test al, al
je short loc_698599
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 019h], 0
loc_698599:
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
sbb al, al
inc al
test al, al
je short loc_6985c7
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [ecx]
push 0
push 1
push eax
call dword ptr [edx + 018h]
test al, al
je short loc_6985c7
xor edi, edi
loc_6985c7:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
