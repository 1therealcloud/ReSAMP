.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_4b8bf0
public loc_4b8c00
.text segment byte public use32 'CODE'
sub_4b8bf0:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_4b8c00
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_4b8c00:
mov ecx, dword ptr [esi + 4]
mov dword ptr [esi + 0Ch], ecx
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 010h], edx
mov dword ptr [esi + 014h], 07D0h
mov byte ptr [esi + 018h], 1
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
