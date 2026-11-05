.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN21CEventAcquaintancePedC2EP4CPed:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __vt__CEventAcquaintancePedHateBadlyLit:byte
public CEventAcquaintancePedHateBadlyLit__ctor
public loc_5ff2a0
public loc_5ff2a3
public loc_5ff2b3
.text segment byte public use32 'CODE'
CEventAcquaintancePedHateBadlyLit__ctor:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 014h]
push edi
mov esi, ecx
call near ptr _ZN21CEventAcquaintancePedC2EP4CPed
mov ecx, dword ptr [esp + 018h]
cmp ecx, -1
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esi], offset __vt__CEventAcquaintancePedHateBadlyLit
mov dword ptr [esi + 018h], ecx
mov ebp, dword ptr [edx]
lea eax, [esi + 01Ch]
mov ebx, eax
mov dword ptr [ebx], ebp
mov ebp, dword ptr [edx + 4]
mov dword ptr [ebx + 4], ebp
mov edx, dword ptr [edx + 8]
mov dword ptr [ebx + 8], edx
jne short loc_5ff2b3
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 018h], ecx
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_5ff2a0
add ecx, 030h
jmp short loc_5ff2a3
loc_5ff2a0:
lea ecx, [edi + 4]
loc_5ff2a3:
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
loc_5ff2b3:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
