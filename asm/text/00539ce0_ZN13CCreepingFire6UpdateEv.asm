.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer14m_FrameCounterE:byte
extern unk_b71b68:byte
public _ZN13CCreepingFire6UpdateEv
public loc_539d0c
public loc_539d0f
.text segment byte public use32 'CODE'
_ZN13CCreepingFire6UpdateEv:
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
mov eax, ecx
and eax, 01Fh
shr ecx, 5
shl eax, 5
and ecx, 01Fh
lea ecx, [eax + ecx*1 + unk_b71b68]
mov al, byte ptr [ecx]
cmp al, 4
je short loc_539d0c
jbe short loc_539d0f
cmp al, 6
ja short loc_539d0f
dec al
mov byte ptr [ecx], al
ret
loc_539d0c:
mov byte ptr [ecx], 0
loc_539d0f:
ret
.text ends
end
