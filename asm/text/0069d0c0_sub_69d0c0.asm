.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_69c3f0:near
public sub_69d0c0
public loc_69d0e1
public loc_69d0f8
public loc_69d104
.text segment byte public use32 'CODE'
sub_69d0c0:
push esi
mov esi, ecx
mov al, byte ptr [esi + 018h]
test al, al
je short loc_69d0f8
test al, al
je short loc_69d104
mov al, byte ptr [esi + 019h]
test al, al
je short loc_69d0e1
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 019h], 0
loc_69d0e1:
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
sbb al, al
inc al
test al, al
je short loc_69d104
loc_69d0f8:
mov edx, dword ptr [esp + 8]
push edx
mov ecx, esi
call near ptr sub_69c3f0
loc_69d104:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
