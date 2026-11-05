.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_constructor:near
extern dummy_46AE30:near
extern nullsub_85:near
public _ZN12CPatrolRouteC2Ev
.text segment byte public use32 'CODE'
_ZN12CPatrolRouteC2Ev:
push ebx
push esi
push edi
push offset nullsub_85
push offset dummy_46AE30
mov esi, ecx
push 8
push 028h
lea edi, [esi + 4]
xor ebx, ebx
push edi
mov dword ptr [esi], ebx
call near ptr __vector_constructor
mov byte ptr [edi], bl
mov byte ptr [edi + 018h], bl
mov byte ptr [esi + 02Ch], bl
mov byte ptr [esi + 044h], bl
mov byte ptr [esi + 054h], bl
mov byte ptr [esi + 06Ch], bl
mov byte ptr [esi + 07Ch], bl
mov byte ptr [esi + 094h], bl
mov byte ptr [esi + 0A4h], bl
mov byte ptr [esi + 0BCh], bl
mov byte ptr [esi + 0CCh], bl
mov byte ptr [esi + 0E4h], bl
mov byte ptr [esi + 0F4h], bl
mov byte ptr [esi + 010Ch], bl
pop edi
mov byte ptr [esi + 011Ch], bl
mov byte ptr [esi + 0134h], bl
mov eax, esi
pop esi
pop ebx
ret
.text ends
end
