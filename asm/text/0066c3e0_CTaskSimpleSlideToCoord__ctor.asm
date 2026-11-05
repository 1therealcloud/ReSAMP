.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CTaskSimpleAnimC2Eb:near
extern __vt__CTaskSimpleSlideToCoord:byte
public CTaskSimpleSlideToCoord__ctor
.text segment byte public use32 'CODE'
CTaskSimpleSlideToCoord__ctor:
push ebx
push esi
xor ebx, ebx
push ebx
mov esi, ecx
call near ptr _ZN15CTaskSimpleAnimC2Eb
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], ebx
mov byte ptr [esi + 04Ch], bl
mov byte ptr [esi + 04Dh], bl
mov dword ptr [esi], offset __vt__CTaskSimpleSlideToCoord
mov edx, dword ptr [ecx]
lea eax, [esi + 064h]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
mov cl, byte ptr [esi + 078h]
mov eax, dword ptr [esp + 014h]
and cl, 0FDh
mov dword ptr [esi + 074h], eax
or cl, 1
mov dword ptr [esi + 070h], edx
mov byte ptr [esi + 078h], cl
mov eax, esi
pop esi
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
