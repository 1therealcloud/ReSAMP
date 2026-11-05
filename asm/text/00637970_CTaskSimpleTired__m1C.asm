.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern dummy_630F70:near
public CTaskSimpleTired__m1C
public loc_637985
public loc_63799f
public loc_6379c9
.text segment byte public use32 'CODE'
CTaskSimpleTired__m1C:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
test eax, eax
push edi
mov edi, dword ptr [esp + 0Ch]
jne short loc_637985
push edi
call near ptr dummy_630F70
loc_637985:
mov al, byte ptr [esi + 014h]
test al, al
je short loc_6379c9
mov al, byte ptr [esi + 015h]
test al, al
je short loc_63799f
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0Ch], eax
mov byte ptr [esi + 015h], 0
loc_63799f:
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
sbb al, al
inc al
test al, al
je short loc_6379c9
mov edx, dword ptr [esi]
push 0
push 0
push edi
mov ecx, esi
call dword ptr [edx + 018h]
pop edi
mov al, 1
pop esi
ret 4
loc_6379c9:
pop edi
xor al, al
pop esi
ret 4
.text ends
end
