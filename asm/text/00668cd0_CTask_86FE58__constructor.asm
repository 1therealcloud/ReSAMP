.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTask_86FE58:byte
public CTask_86FE58__constructor
.text segment byte public use32 'CODE'
CTask_86FE58__constructor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset __vt__CTask_86FE58
mov eax, dword ptr [edx]
lea ecx, [esi + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 028h], eax
mov al, byte ptr [esi + 02Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 018h]
or al, 1
mov byte ptr [esi + 02Ch], al
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], edx
mov eax, esi
pop esi
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
