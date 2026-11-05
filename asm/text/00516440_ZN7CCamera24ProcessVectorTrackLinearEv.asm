.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_50d350:near
extern unk_858c54:byte
public _ZN7CCamera24ProcessVectorTrackLinearEv
public loc_516456
public loc_516482
public loc_516495
.text segment byte public use32 'CODE'
_ZN7CCamera24ProcessVectorTrackLinearEv:
push ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_516456
fadd dword ptr ds:[unk_858c54]
loc_516456:
fcom dword ptr [ecx + 0C60h]
fnstsw ax
test ah, 041h
jp short loc_516482
fsub dword ptr [ecx + 0C5Ch]
push ecx
fld dword ptr [ecx + 0C60h]
fsub dword ptr [ecx + 0C5Ch]
fdivp st(1), st(0)
fstp dword ptr [esp]
call near ptr sub_50d350
pop ecx
ret
loc_516482:
mov al, byte ptr [ecx + 0CEFh]
fstp st(0)
test al, al
je short loc_516495
mov byte ptr [ecx + 0C8Ch], 1
loc_516495:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
