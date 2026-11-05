.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii
.text segment byte public use32 'CODE'
_ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii:
mov eax, ecx
mov ecx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 0Ch], 0C479FF5Ch
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 010h], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 014h], edx
mov dword ptr [eax + 018h], ecx
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
