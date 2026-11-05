.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_858c20:byte
extern unk_858ca8:byte
public _ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D
public loc_692435
public loc_69244e
public loc_692455
public loc_692457
public loc_6924a1
public loc_6924a4
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuck15ControlDuckMoveE9CVector2D:
mov eax, dword ptr [ecx + 01Ch]
cmp eax, 03F800000h
mov byte ptr [ecx + 01Bh], 1
je near ptr loc_6924a4
mov edx, 0BF800000h
cmp eax, edx
je near ptr loc_6924a4
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858ca8]
fld dword ptr [esp + 8]
fsub dword ptr [ecx + 020h]
fcom st(1)
fnstsw ax
test ah, 041h
jne short loc_692435
fstp st(0)
fadd dword ptr [ecx + 020h]
fstp dword ptr [ecx + 020h]
jmp short loc_692457
loc_692435:
fld st(1)
fchs
fxch st(1)
fcompp
fnstsw ax
test ah, 5
jp short loc_69244e
fld dword ptr [ecx + 020h]
fsub st(0), st(1)
fstp dword ptr [ecx + 020h]
jmp short loc_692455
loc_69244e:
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 020h], eax
loc_692455:
fstp st(0)
loc_692457:
fld dword ptr [esp + 8]
fabs
fcomp dword ptr ds:[unk_858b1c]
fnstsw ax
test ah, 5
jp short loc_6924a4
fld dword ptr [esp + 4]
fabs
fcomp dword ptr ds:[unk_858c20]
fnstsw ax
test ah, 041h
jne short loc_6924a4
fld dword ptr [esp + 4]
mov dword ptr [ecx + 020h], 0
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6924a1
mov dword ptr [ecx + 01Ch], 03F800000h
mov al, 1
ret 8
loc_6924a1:
mov dword ptr [ecx + 01Ch], edx
loc_6924a4:
mov al, 1
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
