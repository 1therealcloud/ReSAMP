.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
extern fZero:byte
public _ZN5CBoat14PruneWakeTrailEv
public loc_6f0e23
public loc_6f0e63
public loc_6f0e71
.text segment byte public use32 'CODE'
_ZN5CBoat14PruneWakeTrailEv:
xor edx, edx
push esi
loc_6f0e23:
movzx eax, dx
fld dword ptr [ecx + eax*4 + 0748h]
lea esi, [ecx + eax*4 + 0748h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_6f0e71
fld dword ptr [esi]
fcomp dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fnstsw ax
test ah, 041h
jne short loc_6f0e63
fld dword ptr [esi]
inc edx
cmp dx, 020h
fsub dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fstp dword ptr [esi]
jb short loc_6f0e23
pop esi
ret
loc_6f0e63:
movzx eax, dx
mov dword ptr [ecx + eax*4 + 0748h], 0
loc_6f0e71:
mov word ptr [ecx + 0644h], dx
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
