.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexWalkRoundFire:byte
public CTaskComplexWalkRoundFire__ctor
.text segment byte public use32 'CODE'
CTaskComplexWalkRoundFire__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTaskComplexWalkRoundFire
mov eax, dword ptr [edx]
lea ecx, [esi + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [edx]
lea ecx, [esi + 020h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov eax, esi
mov dword ptr [ecx + 8], edx
pop esi
ret 010h
.text ends
end
