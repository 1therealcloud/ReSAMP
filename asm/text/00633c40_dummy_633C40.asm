.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public dummy_633C40
public loc_633c54
public loc_633c6a
.text segment byte public use32 'CODE'
dummy_633C40:
mov eax, dword ptr [ecx + 054h]
test eax, eax
jne short loc_633c6a
cmp dword ptr [ecx + 8], -1
jne short loc_633c54
mov dword ptr [ecx + 8], 0
loc_633c54:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esp + 4]
add edx, eax
mov dword ptr [ecx + 048h], edx
mov dword ptr [ecx + 054h], 1
loc_633c6a:
ret 4
db 090h,090h,090h
.text ends
end
