.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern fVehicleLODDistance:byte
extern sniperZoomValue:byte
extern unk_858c54:byte
extern unk_85f0a0:byte
extern unk_ba67a1:byte
public _ZN6CRadar18CalculateBlipAlphaEf
public loc_58342e
public loc_58345c
public loc_583473
.text segment byte public use32 'CODE'
_ZN6CRadar18CalculateBlipAlphaEf:
push ecx
mov al, byte ptr ds:[unk_ba67a1]
test al, al
je short loc_58342e
or al, 0FFh
pop ecx
ret
loc_58342e:
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_85f0a0]
fmul dword ptr ds:[sniperZoomValue]
call near ptr __ftol2
mov ecx, 0FFh
sub ecx, eax
test ecx, ecx
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_58345c
fadd dword ptr ds:[unk_858c54]
loc_58345c:
fld dword ptr ds:[fVehicleLODDistance]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_583473
fstp st(0)
fld dword ptr ds:[fVehicleLODDistance]
loc_583473:
add esp, 4
jmp near ptr __ftol2
db 090h,090h,090h,090h,090h
.text ends
end
