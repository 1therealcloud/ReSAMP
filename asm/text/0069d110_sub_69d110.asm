.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_69c3f0:near
public sub_69d110
public loc_69d136
public loc_69d14d
public loc_69d155
.text segment byte public use32 'CODE'
sub_69d110:
push esi
mov esi, ecx
mov al, byte ptr [esi + 018h]
test al, al
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_69d14d
test al, al
je short loc_69d155
mov al, byte ptr [esi + 019h]
test al, al
je short loc_69d136
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], eax
mov byte ptr [esi + 019h], 0
loc_69d136:
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
cmp eax, ecx
sbb al, al
inc al
test al, al
je short loc_69d155
loc_69d14d:
push edi
mov ecx, esi
call near ptr sub_69c3f0
loc_69d155:
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 0Ch]
neg al
pop edi
sbb eax, eax
not eax
and eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
