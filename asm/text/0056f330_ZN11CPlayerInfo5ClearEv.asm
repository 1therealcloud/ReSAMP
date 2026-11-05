.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CGameLogic17IsCoopGameGoingOnEv:near
extern _ZN10CStreaming19SetModelIsDeletableEi:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern unk_b7cedc:byte
public _ZN11CPlayerInfo5ClearEv
public loc_56f355
public loc_56f4d3
.text segment byte public use32 'CODE'
_ZN11CPlayerInfo5ClearEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0B4h]
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esi], ebx
mov dword ptr [esi + 0B0h], ebx
je short loc_56f355
and dword ptr [eax + 040h], 0FBFFFFFFh
mov dword ptr [esi + 0B4h], ebx
loc_56f355:
mov dword ptr [esi + 0BCh], ebx
mov dword ptr [esi + 0B8h], ebx
mov byte ptr [esi + 0DCh], bl
mov word ptr [esi + 0130h], bx
mov dword ptr [esi + 0134h], 03F800000h
mov byte ptr [esi + 0DDh], bl
mov byte ptr [esi + 0DEh], bl
mov byte ptr [esi + 0DFh], bl
mov byte ptr [esi + 0D5h], bl
mov byte ptr [esi + 0D4h], bl
mov dword ptr [esi + 0CCh], ebx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 0D0h], eax
mov al, 064h
mov byte ptr [esi + 0150h], al
mov byte ptr [esi + 014Fh], al
mov eax, 1
mov byte ptr [esi + 0153h], al
mov dword ptr [esi + 0C0h], ebx
mov dword ptr [esi + 0C4h], 3
mov dword ptr [esi + 0E4h], ebx
mov dword ptr [esi + 0E8h], ebx
mov dword ptr [esi + 0ECh], ebx
mov dword ptr [esi + 0F4h], ebx
mov dword ptr [esi + 0F0h], ebx
mov dword ptr [esi + 0F8h], ebx
mov dword ptr [esi + 0FCh], ebx
mov dword ptr [esi + 0100h], ebx
mov dword ptr [esi + 0104h], ebx
mov dword ptr [esi + 0108h], ebx
mov dword ptr [esi + 010Ch], ebx
mov dword ptr [esi + 0110h], ebx
mov dword ptr [esi + 0114h], ebx
mov dword ptr [esi + 0118h], ebx
mov dword ptr [esi + 011Ch], ebx
mov dword ptr [esi + 0120h], ebx
mov dword ptr [esi + 0124h], ebx
mov dword ptr [esi + 0128h], ebx
mov dword ptr [esi + 012Ch], ebx
mov byte ptr [esi + 014Ch], bl
mov byte ptr [esi + 014Dh], bl
mov byte ptr [esi + 014Eh], bl
mov byte ptr [esi + 0151h], bl
mov byte ptr [esi + 0152h], bl
mov dword ptr [esi + 0138h], ebx
mov dword ptr [esi + 013Ch], ebx
mov dword ptr [esi + 0140h], ebx
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov word ptr [ecx + unk_b7cedc], bx
mov word ptr [esi + 0156h], ax
cmp byte ptr [esi + 0188h], bl
mov dword ptr [esi + 0148h], ebx
mov byte ptr [esi + 0154h], bl
mov byte ptr [esi + 0158h], bl
mov dword ptr [esi + 018Ch], ebx
je short loc_56f4d3
call near ptr _ZN10CGameLogic17IsCoopGameGoingOnEv
cmp byte ptr [esi + 0188h], bl
je short loc_56f4d3
push 0173h
call near ptr _ZN10CStreaming19SetModelIsDeletableEi
add esp, 4
mov byte ptr [esi + 0188h], bl
mov dword ptr [esi + 018Ch], ebx
loc_56f4d3:
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
