.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern fZero:byte
extern sniperZoomValue:byte
extern unk_858b38:byte
extern unk_c3efab:byte
public _ZN7CCamera11ProcessFadeEv
public loc_50b604
public loc_50b628
public loc_50b640
public loc_50b65b
public loc_50b67b
public loc_50b69f
public loc_50b6b2
public loc_50b6b8
public loc_50b6c8
.text segment byte public use32 'CODE'
_ZN7CCamera11ProcessFadeEv:
cmp byte ptr [ecx + 051h], 1
jne near ptr loc_50b6c8
mov ax, word ptr [ecx + 0C30h]
xor edx, edx
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_50b640
fld dword ptr [ecx + 0C04h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_50b604
mov dword ptr [ecx + 0BFCh], edx
jmp short loc_50b628
loc_50b604:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fdiv dword ptr [ecx + 0C04h]
fmul dword ptr ds:[sniperZoomValue]
fsubr dword ptr [ecx + 0BFCh]
fstp dword ptr [ecx + 0BFCh]
loc_50b628:
fld dword ptr [ecx + 0BFCh]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_50b6b8
mov byte ptr [ecx + 051h], dl
jmp short loc_50b6b2
loc_50b640:
cmp ax, dx
jne short loc_50b6b8
fld dword ptr [ecx + 0BFCh]
fcomp dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 1
jne short loc_50b65b
mov byte ptr [ecx + 051h], dl
loc_50b65b:
fld dword ptr [ecx + 0C04h]
mov edx, 0437F0000h
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_50b67b
mov dword ptr [ecx + 0BFCh], edx
jmp short loc_50b69f
loc_50b67b:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fdiv dword ptr [ecx + 0C04h]
fmul dword ptr ds:[sniperZoomValue]
fadd dword ptr [ecx + 0BFCh]
fstp dword ptr [ecx + 0BFCh]
loc_50b69f:
fld dword ptr [ecx + 0BFCh]
fcomp dword ptr ds:[sniperZoomValue]
fnstsw ax
test ah, 1
jne short loc_50b6b8
loc_50b6b2:
mov dword ptr [ecx + 0BFCh], edx
loc_50b6b8:
fld dword ptr [ecx + 0BFCh]
call near ptr __ftol2
mov byte ptr ds:[unk_c3efab], al
loc_50b6c8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
