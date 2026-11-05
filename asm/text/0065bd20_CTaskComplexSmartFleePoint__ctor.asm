.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __vt__CTaskComplexSmartFleePoint:byte
public CTaskComplexSmartFleePoint__ctor
public loc_65bd8d
.text segment byte public use32 'CODE'
CTaskComplexSmartFleePoint__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset __vt__CTaskComplexSmartFleePoint
mov edx, dword ptr [ecx]
lea eax, [esi + 018h]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dl, byte ptr [esp + 0Ch]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 028h], eax
xor eax, eax
mov byte ptr [esi + 024h], dl
mov dword ptr [esi + 02Ch], ecx
mov dword ptr [esi + 030h], 7
mov dword ptr [esi + 034h], eax
mov dword ptr [esi + 038h], eax
mov byte ptr [esi + 03Ch], al
mov byte ptr [esi + 03Dh], al
mov byte ptr [esi + 040h], al
mov byte ptr [esi + 041h], al
mov eax, dword ptr [esi + 028h]
cmp eax, -1
je short loc_65bd8d
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 034h], edx
mov dword ptr [esi + 038h], eax
mov byte ptr [esi + 03Ch], 1
loc_65bd8d:
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
