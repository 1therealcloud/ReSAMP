.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_858c54:byte
public CCamera__transverse
public loc_50d1e7
.text segment byte public use32 'CODE'
CCamera__transverse:
push ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
push esi
jge short loc_50d1e7
fadd dword ptr ds:[unk_858c54]
loc_50d1e7:
mov eax, dword ptr [esp + 010h]
fst dword ptr [ecx + 0C5Ch]
fadd dword ptr [esp + 014h]
lea edx, [ecx + 0C64h]
fstp dword ptr [ecx + 0C60h]
mov esi, dword ptr [eax]
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov eax, dword ptr [esp + 0Ch]
mov esi, dword ptr [eax]
lea edx, [ecx + 0C70h]
mov dword ptr [edx], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [edx + 4], esi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov dl, byte ptr [esp + 018h]
mov byte ptr [ecx + 0C7Ch], dl
pop esi
pop ecx
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
