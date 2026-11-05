.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed15SetRealMoveAnimEv:near
extern unk_858ca0:byte
public sub_60c520
public loc_60c539
public loc_60c584
public loc_60c589
public loc_60c5b1
public loc_60c5c6
public loc_60c5db
public loc_60c5e8
.text segment byte public use32 'CODE'
sub_60c520:
mov edx, dword ptr [esp + 4]
test edx, edx
je short loc_60c589
mov eax, dword ptr [ecx + 014h]
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_60c584
lea esi, [ecx + 4]
lea eax, [ecx + 4]
loc_60c539:
fld dword ptr [edx]
fsub dword ptr [eax]
mov eax, dword ptr [ecx + 0480h]
fld dword ptr [edx + 4]
fsub dword ptr [esi + 4]
pop esi
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [eax + 014h]
mov edx, dword ptr [ecx + 0480h]
fld dword ptr [edx + 014h]
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 041h
jne short loc_60c5e8
mov dword ptr [edx + 014h], 040000000h
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
ret 4
loc_60c584:
add eax, 030h
jmp short loc_60c539
loc_60c589:
mov eax, dword ptr [ecx + 0534h]
sub eax, 4
je short loc_60c5db
sub eax, 2
je short loc_60c5c6
dec eax
je short loc_60c5b1
mov edx, dword ptr [ecx + 0480h]
mov dword ptr [edx + 014h], 0
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
ret 4
loc_60c5b1:
mov eax, dword ptr [ecx + 0480h]
mov dword ptr [eax + 014h], 040200000h
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
ret 4
loc_60c5c6:
mov edx, dword ptr [ecx + 0480h]
mov dword ptr [edx + 014h], 03FE66666h
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
ret 4
loc_60c5db:
mov eax, dword ptr [ecx + 0480h]
mov dword ptr [eax + 014h], 03F800000h
loc_60c5e8:
call near ptr _ZN10CPlayerPed15SetRealMoveAnimEv
ret 4
.text ends
end
