.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CAutomobile14ProcessControlEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _max:near
extern fOne:byte
extern fZero:byte
extern unk_858b1c:byte
extern unk_871c14:byte
extern unk_871c18:byte
extern unk_871c1c:byte
extern unk_8d346c:byte
public _ZN8CTrailer14ProcessControlEv
public loc_6ced8e
public loc_6ced92
public loc_6ceddd
public loc_6cede9
public loc_6cedf0
public loc_6cedf6
public loc_6cee12
public loc_6cee2d
public loc_6cee33
public loc_6cee39
public loc_6cee4d
.text segment byte public use32 'CODE'
_ZN8CTrailer14ProcessControlEv:
push esi
mov esi, ecx
call near ptr _ZN11CAutomobile14ProcessControlEv
mov eax, dword ptr [esi + 01Ch]
shr eax, 6
test al, 1
jne near ptr loc_6cee4d
cmp dword ptr [esi + 09ECh], 0C47A0000h
je near ptr loc_6cee4d
mov ecx, dword ptr [esi + 04C4h]
test ecx, ecx
je short loc_6ced92
fld dword ptr [esi + 09ECh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6ced8e
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_871c14]
fsubr dword ptr [esi + 09ECh]
fld dword ptr ds:[fZero]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_6cedf0
fstp st(0)
fld dword ptr ds:[fZero]
jmp short loc_6cedf0
loc_6ced8e:
test ecx, ecx
jne short loc_6cedf6
loc_6ced92:
fld dword ptr [esi + 09ECh]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp short loc_6cedf6
fld dword ptr [esi + 09ECh]
fcomp dword ptr ds:[unk_858b1c]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_6ceddd
fmul dword ptr ds:[unk_871c18]
push ecx
fadd dword ptr [esi + 09ECh]
fstp dword ptr [esp]
push 03F800000h
call near ptr _max
add esp, 8
jmp short loc_6cede9
loc_6ceddd:
fmul dword ptr ds:[unk_871c1c]
fadd dword ptr [esi + 09ECh]
loc_6cede9:
mov byte ptr [esi + 0B8h], 0
loc_6cedf0:
fstp dword ptr [esi + 09ECh]
loc_6cedf6:
mov al, byte ptr [esi + 036h]
shr al, 3
cmp al, 0Ah
je short loc_6cee12
cmp al, 0Bh
je short loc_6cee12
mov ecx, dword ptr [esi + 09ECh]
mov dword ptr [esi + 09F0h], ecx
jmp short loc_6cee39
loc_6cee12:
fld dword ptr ds:[unk_8d346c]
fcomp dword ptr [esi + 09ECh]
fnstsw ax
test ah, 041h
jne short loc_6cee2d
fld dword ptr ds:[unk_8d346c]
jmp short loc_6cee33
loc_6cee2d:
fld dword ptr [esi + 09ECh]
loc_6cee33:
fstp dword ptr [esi + 09F0h]
loc_6cee39:
mov edx, dword ptr [esi + 09F0h]
mov eax, edx
mov dword ptr [esi + 09E0h], edx
mov dword ptr [esi + 09E4h], eax
loc_6cee4d:
pop esi
ret
db 090h
.text ends
end
