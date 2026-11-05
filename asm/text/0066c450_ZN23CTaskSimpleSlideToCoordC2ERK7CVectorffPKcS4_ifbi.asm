.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleRunNamedAnim__ctor:near
extern __vt__CTaskSimpleSlideToCoord:byte
public _ZN23CTaskSimpleSlideToCoordC2ERK7CVectorffPKcS4_ifbi
.text segment byte public use32 'CODE'
_ZN23CTaskSimpleSlideToCoordC2ERK7CVectorffPKcS4_ifbi:
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr [esp + 01Ch]
push esi
push 0
push 0
push eax
mov eax, dword ptr [esp + 028h]
push 0
mov esi, ecx
mov ecx, dword ptr [esp + 038h]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 02Ch]
push eax
push ecx
push edx
mov ecx, esi
call near ptr CTaskSimpleRunNamedAnim__ctor
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset __vt__CTaskSimpleSlideToCoord
mov edx, dword ptr [ecx]
lea eax, [esi + 064h]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 074h], eax
or byte ptr [esi + 078h], 3
mov dword ptr [esi + 070h], edx
mov dword ptr [esi + 07Ch], 0FFFFFFFFh
mov eax, esi
pop esi
ret 024h
db 090h,090h,090h,090h,090h,090h
.text ends
end
