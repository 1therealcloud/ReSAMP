.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer14m_FrameCounterE:byte
public sub_6023a0
public loc_6023e5
public loc_602403
.text segment byte public use32 'CODE'
sub_6023a0:
mov eax, ecx
mov cl, byte ptr [eax + 012Ch]
push ebx
and cl, 0FEh
push esi
or cl, 0Eh
push edi
xor edi, edi
mov byte ptr [eax + 012Ch], cl
mov byte ptr [eax + 0154h], 0FFh
mov dword ptr [eax + 0134h], edi
mov dword ptr [eax + 0138h], 041F00000h
mov edx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
dec edx
mov dword ptr [eax + 0130h], edx
lea ecx, [eax + 8]
mov edx, 8
loc_6023e5:
mov dword ptr [ecx - 8], edi
mov dword ptr [ecx - 4], edi
mov dword ptr [ecx], edi
add ecx, 0Ch
dec edx
jne short loc_6023e5
xor ecx, ecx
lea esi, [eax + 07Eh]
lea edx, [eax + 0B8h]
mov ebx, 2
loc_602403:
mov dword ptr [edx], edi
mov word ptr [esi], 07D0h
mov byte ptr [eax + ecx*1 + 060h], 5
inc ecx
add edx, 4
add esi, ebx
cmp ecx, 01Dh
jl short loc_602403
mov cl, 0Ah
mov byte ptr [eax + 07Ch], cl
mov byte ptr [eax + 07Bh], cl
mov cl, 9
mov byte ptr [eax + 07Ah], cl
mov byte ptr [eax + 079h], cl
mov byte ptr [eax + 078h], cl
mov byte ptr [eax + 077h], cl
mov byte ptr [eax + 076h], cl
mov byte ptr [eax + 070h], cl
mov byte ptr [eax + 06Fh], cl
mov cl, 1
mov dl, 7
mov byte ptr [eax + 063h], cl
mov byte ptr [eax + 062h], cl
mov byte ptr [eax + 061h], cl
mov ecx, 0FA0h
mov esi, 01F40h
mov byte ptr [eax + 074h], dl
mov byte ptr [eax + 072h], dl
mov dl, 6
mov word ptr [eax + 0B6h], cx
mov word ptr [eax + 0B4h], cx
mov ecx, 01770h
pop edi
mov byte ptr [eax + 073h], dl
mov byte ptr [eax + 06Ch], dl
mov byte ptr [eax + 06Dh], dl
mov byte ptr [eax + 06Bh], dl
mov edx, 01388h
mov word ptr [eax + 0B2h], si
mov word ptr [eax + 0B0h], cx
mov word ptr [eax + 0AEh], cx
mov word ptr [eax + 0ACh], cx
mov word ptr [eax + 0A8h], si
mov word ptr [eax + 0A6h], cx
mov word ptr [eax + 0A2h], cx
mov word ptr [eax + 0A0h], cx
mov word ptr [eax + 09Eh], cx
mov word ptr [eax + 09Ch], cx
mov word ptr [eax + 09Ah], cx
mov word ptr [eax + 096h], si
mov word ptr [eax + 094h], cx
mov word ptr [eax + 092h], cx
mov ecx, 0BB8h
pop esi
mov byte ptr [eax + 067h], bl
mov byte ptr [eax + 066h], bl
mov byte ptr [eax + 065h], bl
mov byte ptr [eax + 064h], bl
mov byte ptr [eax + 075h], 8
mov byte ptr [eax + 071h], 8
mov byte ptr [eax + 06Eh], 5
mov byte ptr [eax + 06Ah], 5
mov byte ptr [eax + 069h], 4
mov byte ptr [eax + 068h], 4
mov word ptr [eax + 0AAh], dx
mov word ptr [eax + 0A4h], dx
mov word ptr [eax + 098h], dx
mov word ptr [eax + 090h], cx
mov word ptr [eax + 08Eh], cx
mov word ptr [eax + 08Ch], cx
mov word ptr [eax + 08Ah], cx
mov word ptr [eax + 088h], cx
mov word ptr [eax + 086h], cx
mov word ptr [eax + 084h], dx
mov word ptr [eax + 082h], dx
mov word ptr [eax + 080h], dx
pop ebx
ret
db 090h
.text ends
end
