.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__SetZoomProgress:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern unk_858c54:byte
public _ZN7CCamera14ProcessFOVLerpEv
public loc_516516
public loc_516542
public loc_516555
.text segment byte public use32 'CODE'
_ZN7CCamera14ProcessFOVLerpEv:
push ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_516516
fadd dword ptr ds:[unk_858c54]
loc_516516:
fcom dword ptr [ecx + 0CA8h]
fnstsw ax
test ah, 041h
jp short loc_516542
fsub dword ptr [ecx + 0CA4h]
push ecx
fld dword ptr [ecx + 0CA8h]
fsub dword ptr [ecx + 0CA4h]
fdivp st(1), st(0)
fstp dword ptr [esp]
call near ptr CCamera__SetZoomProgress
pop ecx
ret
loc_516542:
mov al, byte ptr [ecx + 0CEDh]
fstp st(0)
test al, al
je short loc_516555
mov byte ptr [ecx + 0CB5h], 1
loc_516555:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
