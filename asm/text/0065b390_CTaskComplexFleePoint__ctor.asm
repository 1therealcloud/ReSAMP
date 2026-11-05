.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __vt__CTaskComplexFleePoint:byte
public CTaskComplexFleePoint__ctor
public loc_65b3f3
.text segment byte public use32 'CODE'
CTaskComplexFleePoint__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset __vt__CTaskComplexFleePoint
mov edx, dword ptr [ecx]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 010h]
xor eax, eax
mov dword ptr [esi + 024h], edx
mov dl, byte ptr [esp + 0Ch]
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
mov byte ptr [esi + 039h], al
mov eax, dword ptr [esi + 024h]
cmp eax, -1
mov dword ptr [esi + 034h], ecx
mov byte ptr [esi + 038h], dl
je short loc_65b3f3
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 028h], ecx
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], 1
loc_65b3f3:
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
