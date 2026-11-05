.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats15m_FlyingCounterE:byte
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern fZero:byte
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_863e78:byte
extern unk_863e7c:byte
extern unk_863e80:byte
extern unk_863e84:byte
extern unk_b78f24:byte
extern unk_b78fa8:byte
public _ZN6CStats21UpdateStatsWhenFlyingEP8CVehicle
public loc_55cc28
public loc_55cc76
public loc_55ccfb
public loc_55cd11
public loc_55cd3c
public loc_55cd50
.text segment byte public use32 'CODE'
_ZN6CStats21UpdateStatsWhenFlyingEP8CVehicle:
push ecx
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 0590h]
test eax, eax
jne near ptr loc_55cd50
mov eax, dword ptr ds:[_ZN6CStats15m_FlyingCounterE]
fild dword ptr ds:[_ZN6CStats15m_FlyingCounterE]
test eax, eax
jge short loc_55cc28
fadd dword ptr ds:[unk_858c54]
loc_55cc28:
fstp dword ptr [esp + 8]
fld dword ptr ds:[unk_b78fa8]
fmul dword ptr ds:[unk_858c4c]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_55cc76
mov ecx, dword ptr ds:[unk_b78f24]
push ecx
push 0DFh
mov dword ptr ds:[_ZN6CStats15m_FlyingCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f24]
push edx
push 0DFh
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
pop ecx
ret
loc_55cc76:
mov al, byte ptr [ecx + 0960h]
test al, al
jne near ptr loc_55cd50
fld dword ptr [ecx + 04Ch]
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fcom dword ptr ds:[unk_863e80]
fnstsw ax
test ah, 041h
je short loc_55cd11
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_55cd11
fcomp dword ptr ds:[unk_863e78]
fnstsw ax
test ah, 041h
jne short loc_55cd50
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_55ccfb
fadd dword ptr ds:[unk_858c54]
loc_55ccfb:
fmul dword ptr ds:[unk_863e7c]
fadd dword ptr [esp + 8]
call near ptr __ftol2
mov dword ptr ds:[_ZN6CStats15m_FlyingCounterE], eax
pop ecx
ret
loc_55cd11:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_55cd3c
fadd dword ptr ds:[unk_858c54]
loc_55cd3c:
fmul dword ptr ds:[unk_863e84]
fadd dword ptr [esp + 8]
call near ptr __ftol2
mov dword ptr ds:[_ZN6CStats15m_FlyingCounterE], eax
loc_55cd50:
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
