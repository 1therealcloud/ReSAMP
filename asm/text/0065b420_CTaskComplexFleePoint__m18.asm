.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public CTaskComplexFleePoint__m18
public loc_65b43f
.text segment byte public use32 'CODE'
CTaskComplexFleePoint__m18:
mov eax, dword ptr [esp + 8]
test eax, eax
push esi
jne short loc_65b43f
or edx, 0FFFFFFFFh
mov dword ptr [ecx + 024h], edx
mov esi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 028h], esi
mov dword ptr [ecx + 02Ch], edx
mov byte ptr [ecx + 030h], 1
loc_65b43f:
mov esi, dword ptr [esp + 010h]
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ecx]
push esi
push eax
mov eax, dword ptr [esp + 010h]
push eax
call dword ptr [edx + 018h]
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
