.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTask_86E1DC__m1C
public loc_632ba2
public loc_632bb3
public loc_632bc5
.text segment byte public use32 'CODE'
CTask_86E1DC__m1C:
mov dl, byte ptr [ecx + 010h]
xor al, al
db 03Ah,0D0h ; cmp dl, al
jne short loc_632ba2
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 0Ch], 07D0h
mov byte ptr [ecx + 010h], 1
cmp byte ptr [ecx + 010h], al
je short loc_632bc5
loc_632ba2:
cmp byte ptr [ecx + 011h], al
je short loc_632bb3
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 8], edx
mov byte ptr [ecx + 011h], al
loc_632bb3:
mov edx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 0Ch]
add eax, edx
cmp dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE], eax
sbb al, al
inc al
loc_632bc5:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
