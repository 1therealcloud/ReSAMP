.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern sub_50d430:near
extern unk_858c54:byte
public _ZN7CCamera23ProcessVectorMoveLinearEv
public loc_5164b6
public loc_5164e2
public loc_5164f5
.text segment byte public use32 'CODE'
_ZN7CCamera23ProcessVectorMoveLinearEv:
push ecx
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
test eax, eax
jge short loc_5164b6
fadd dword ptr ds:[unk_858c54]
loc_5164b6:
fcom dword ptr [ecx + 0CC0h]
fnstsw ax
test ah, 041h
jp short loc_5164e2
fsub dword ptr [ecx + 0CBCh]
push ecx
fld dword ptr [ecx + 0CC0h]
fsub dword ptr [ecx + 0CBCh]
fdivp st(1), st(0)
fstp dword ptr [esp]
call near ptr sub_50d430
pop ecx
ret
loc_5164e2:
mov al, byte ptr [ecx + 0CEEh]
fstp st(0)
test al, al
je short loc_5164f5
mov byte ptr [ecx + 0CECh], 1
loc_5164f5:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
