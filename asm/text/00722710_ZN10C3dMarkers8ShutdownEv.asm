.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RemoveRefsCBP8RpAtomicPv:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN10C3dMarkers15m_pRpClumpArrayE:byte
extern unk_c7c6f8:byte
extern unk_c7ddb8:byte
extern unk_c7f1b8:byte
public _ZN10C3dMarkers8ShutdownEv
public loc_722720
public loc_72274e
public loc_722763
public loc_722782
public loc_722798
public loc_7227a0
.text segment byte public use32 'CODE'
_ZN10C3dMarkers8ShutdownEv:
push ebx
push esi
push edi
mov esi, offset unk_c7ddb8
xor ebx, ebx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_722720:
cmp dword ptr [esi - 018h], ebx
je short loc_72274e
mov eax, dword ptr [esi - 018h]
mov dword ptr [esi - 0Ch], ebx
mov dword ptr [esi], ebx
mov byte ptr [esi - 0Eh], bl
mov byte ptr [esi - 0Dh], bl
mov word ptr [esi - 010h], 0101h
mov edi, dword ptr [eax + 4]
push eax
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 8
mov dword ptr [esi - 018h], ebx
loc_72274e:
add esi, 0A0h
cmp esi, offset unk_c7f1b8
jl short loc_722720
xor edi, edi
mov esi, offset _ZN10C3dMarkers15m_pRpClumpArrayE
loc_722763:
mov eax, dword ptr [esi]
cmp eax, ebx
je short loc_7227a0
push ebx
push offset _Z12RemoveRefsCBP8RpAtomicPv
push eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov eax, dword ptr [esi]
push eax
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 010h
xor eax, eax
loc_722782:
cmp edi, eax
je short loc_722798
mov ecx, dword ptr [eax*4 + _ZN10C3dMarkers15m_pRpClumpArrayE]
cmp ecx, dword ptr [esi]
jne short loc_722798
mov dword ptr [eax*4 + _ZN10C3dMarkers15m_pRpClumpArrayE], ebx
loc_722798:
inc eax
cmp eax, 7
jl short loc_722782
mov dword ptr [esi], ebx
loc_7227a0:
add esi, 4
inc edi
cmp esi, offset unk_c7c6f8
jl short loc_722763
pop edi
pop esi
pop ebx
ret
.text ends
end
