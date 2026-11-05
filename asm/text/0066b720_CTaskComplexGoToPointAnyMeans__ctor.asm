.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexGoToPointAnyMeans:byte
public CTaskComplexGoToPointAnyMeans__ctor
.text segment byte public use32 'CODE'
CTaskComplexGoToPointAnyMeans__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi], offset __vt__CTaskComplexGoToPointAnyMeans
mov edx, dword ptr [ecx]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esi + 01Ch], eax
xor eax, eax
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 018h], edx
mov dword ptr [esi + 024h], ecx
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
