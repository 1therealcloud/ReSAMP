.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_62fd50:near
public CTask_86DE04__m28
public loc_6377e0
public loc_63782a
public loc_63783c
.text segment byte public use32 'CODE'
CTask_86DE04__m28:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esi + 8]
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 010h]
cmp eax, 02C5h
jne short loc_63783c
mov al, byte ptr [esi + 018h]
test al, al
je short loc_63783c
mov al, byte ptr [esi + 019h]
test al, al
je short loc_6377e0
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], ecx
mov byte ptr [esi + 019h], 0
loc_6377e0:
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, ecx
cmp eax, edx
sbb al, al
inc al
test al, al
je short loc_63783c
mov edi, dword ptr [esp + 0Ch]
cmp byte ptr [edi + 0484h], 2
je short loc_63782a
mov ecx, dword ptr [edi + 058Ch]
mov eax, dword ptr [ecx]
push 0
call dword ptr [eax + 0E4h]
test al, al
jne short loc_63782a
push edi
push 0D6h
mov ecx, esi
call near ptr sub_62fd50
pop edi
pop esi
ret 4
loc_63782a:
push edi
push 02C1h
mov ecx, esi
call near ptr sub_62fd50
pop edi
pop esi
ret 4
loc_63783c:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
