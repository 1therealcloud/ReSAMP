.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vt__CEventFireNearby:byte
public CEventFireNearby__ctor
.text segment byte public use32 'CODE'
CEventFireNearby__ctor:
mov edx, dword ptr [esp + 4]
mov eax, ecx
xor ecx, ecx
mov dword ptr [eax + 4], ecx
mov byte ptr [eax + 8], cl
push esi
mov byte ptr [eax + 0Ch], 1
mov word ptr [eax + 0Eh], 0C8h
mov word ptr [eax + 010h], 0FFFFh
mov dword ptr [eax], offset __vt__CEventFireNearby
mov esi, dword ptr [edx]
lea ecx, [eax + 014h]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
