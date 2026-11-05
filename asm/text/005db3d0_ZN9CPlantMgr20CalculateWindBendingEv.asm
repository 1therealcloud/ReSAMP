.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CWeather4WindE:byte
extern _rand:near
extern fOne:byte
extern gravity:byte
extern unk_858b4c:byte
extern unk_858b8c:byte
extern unk_858bfc:byte
extern unk_858c54:byte
extern unk_858cc4:byte
extern unk_859f00:byte
extern unk_863988:byte
extern unk_8ccf2c:byte
extern unk_8ccf30:byte
extern unk_c09168:byte
extern unk_c0916c:byte
public _ZN9CPlantMgr20CalculateWindBendingEv
public loc_5db3f0
public loc_5db432
public loc_5db442
public loc_5db460
public loc_5db470
public loc_5db4a2
.text segment byte public use32 'CODE'
_ZN9CPlantMgr20CalculateWindBendingEv:
push ecx
mov cl, byte ptr ds:[unk_c0916c]
mov eax, 1
db 084h,0C8h ; test al, cl
jne short loc_5db3f0
or dword ptr ds:[unk_c0916c], eax
call near ptr _rand
mov dword ptr ds:[unk_c09168], eax
loc_5db3f0:
fld dword ptr ds:[_ZN8CWeather4WindE]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_5db470
fld dword ptr ds:[_ZN8CWeather4WindE]
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 5
jp short loc_5db442
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 0FFFh
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_5db432
fadd dword ptr ds:[unk_858c54]
loc_5db432:
fmul dword ptr ds:[unk_863988]
fsin
fmul dword ptr ds:[unk_858b4c]
pop ecx
ret
loc_5db442:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and ecx, 0FFFh
test ecx, ecx
db 089h,04Ch,024h,00h ; mov dword ptr [esp], ecx
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_5db460
fadd dword ptr ds:[unk_858c54]
loc_5db460:
fmul dword ptr ds:[unk_863988]
fsin
fmul dword ptr ds:[gravity]
pop ecx
ret
loc_5db470:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr ds:[unk_c09168]
lea eax, [eax + edx*8]
and eax, 0FFFFh
mov ecx, eax
shr ecx, 0Ch
and eax, 0FFFh
and ecx, 0Fh
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_5db4a2
fadd dword ptr ds:[unk_858c54]
loc_5db4a2:
fmul dword ptr ds:[unk_858bfc]
inc ecx
fld dword ptr ds:[fOne]
fsub st(0), st(1)
fmul dword ptr [ecx*4 + unk_8ccf2c]
fxch st(1)
and ecx, 0Fh
fmul dword ptr [ecx*4 + unk_8ccf30]
faddp st(1), st(0)
fadd dword ptr ds:[fOne]
fmul dword ptr ds:[_ZN8CWeather4WindE]
fmul dword ptr ds:[unk_859f00]
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
