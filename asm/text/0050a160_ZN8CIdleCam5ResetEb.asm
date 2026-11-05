.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad6GetPadEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN8CIdleCam5ResetEb
public loc_50a1f1
.text segment byte public use32 'CODE'
_ZN8CIdleCam5ResetEb:
sub esp, 0Ch
xor edx, edx
push esi
mov esi, edx
lea eax, [ecx + 4]
mov dword ptr [eax], esi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], esi
lea eax, [ecx + 018h]
mov dword ptr [eax], esi
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 8], esi
mov eax, 0BF800000h
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 02Ch], eax
mov dword ptr [ecx + 034h], eax
mov dword ptr [ecx + 05Ch], eax
mov dword ptr [ecx + 060h], eax
mov dword ptr [ecx + 064h], eax
mov dword ptr [ecx + 03Ch], eax
mov dword ptr [ecx + 080h], eax
cmp byte ptr [esp + 014h], dl
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], edx
mov dword ptr [ecx], edx
mov dword ptr [esp + 4], edx
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], edx
mov dword ptr [ecx + 058h], 3
mov byte ptr [ecx + 078h], dl
mov dword ptr [ecx + 070h], 0428C0000h
mov dword ptr [ecx + 054h], edx
mov byte ptr [ecx + 079h], dl
mov dword ptr [ecx + 024h], 03F800000h
je short loc_50a1f1
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push edx
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov dword ptr [eax + 0120h], esi
loc_50a1f1:
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
