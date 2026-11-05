.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplex_870520:byte
public CTaskComplex_870520__ctor
.text segment byte public use32 'CODE'
CTaskComplex_870520__ctor:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexC2Ev
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi], offset __vt__CTaskComplex_870520
mov edx, dword ptr [ecx]
lea eax, [esi + 0Ch]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dl, byte ptr [esp + 8]
mov dword ptr [eax + 8], ecx
mov cl, byte ptr [esp + 010h]
or eax, 0FFFFFFFFh
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 01Ch], eax
mov al, byte ptr [esp + 014h]
and al, 1
shl al, 1
mov byte ptr [esi + 020h], dl
mov dl, byte ptr [esi + 021h]
and cl, 1
or al, cl
shl al, 3
and dl, 0E0h
or al, dl
mov byte ptr [esi + 021h], al
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
