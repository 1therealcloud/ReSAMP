.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern _ZTV25CTaskComplexGoToAttractor:byte
public _ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii
.text segment byte public use32 'CODE'
_ZN25CTaskComplexGoToAttractorC2EP13CPedAttractorRK7CVectorffii:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi], offset _ZTV25CTaskComplexGoToAttractor
mov eax, dword ptr [edx]
lea ecx, [esi + 010h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 018h]
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], edx
mov eax, esi
pop esi
ret 018h
db 090h,090h
.text ends
end
