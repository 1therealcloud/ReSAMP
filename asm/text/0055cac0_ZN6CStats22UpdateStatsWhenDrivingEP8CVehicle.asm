.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats16m_DrivingCounterE:byte
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_863e68:byte
extern unk_863e6c:byte
extern unk_863e70:byte
extern unk_863e74:byte
extern unk_b78f20:byte
extern unk_b78fa4:byte
public _ZN6CStats22UpdateStatsWhenDrivingEP8CVehicle
public loc_55cad3
public loc_55cae8
public loc_55cb36
public loc_55cb72
public loc_55cba8
public loc_55cbbe
public loc_55cbe9
public loc_55cbfd
.text segment byte public use32 'CODE'
_ZN6CStats22UpdateStatsWhenDrivingEP8CVehicle:
push ecx
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [edx + 0590h]
xor ecx, ecx
test eax, eax
jne short loc_55cad3
mov ecx, edx
loc_55cad3:
mov eax, dword ptr ds:[_ZN6CStats16m_DrivingCounterE]
fild dword ptr ds:[_ZN6CStats16m_DrivingCounterE]
test eax, eax
jge short loc_55cae8
fadd dword ptr ds:[unk_858c54]
loc_55cae8:
fstp dword ptr [esp + 8]
fld dword ptr ds:[unk_b78fa4]
fmul dword ptr ds:[unk_858c4c]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jp short loc_55cb36
mov ecx, dword ptr ds:[unk_b78f20]
push ecx
push 0A0h
mov dword ptr ds:[_ZN6CStats16m_DrivingCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f20]
push edx
push 0A0h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
pop ecx
ret
loc_55cb36:
fld dword ptr [edx + 04Ch]
fld dword ptr [edx + 048h]
fld dword ptr [edx + 044h]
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
fcom dword ptr ds:[unk_863e70]
fnstsw ax
test ah, 041h
je short loc_55cbbe
test ecx, ecx
je short loc_55cb72
mov al, byte ptr [ecx + 0960h]
test al, al
je short loc_55cbbe
loc_55cb72:
fcomp dword ptr ds:[unk_863e68]
fnstsw ax
test ah, 041h
jne short loc_55cbfd
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_55cba8
fadd dword ptr ds:[unk_858c54]
loc_55cba8:
fmul dword ptr ds:[unk_863e6c]
fadd dword ptr [esp + 8]
call near ptr __ftol2
mov dword ptr ds:[_ZN6CStats16m_DrivingCounterE], eax
pop ecx
ret
loc_55cbbe:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
db 0DBh,044h,024h,00h ; fild dword ptr [esp]
jge short loc_55cbe9
fadd dword ptr ds:[unk_858c54]
loc_55cbe9:
fmul dword ptr ds:[unk_863e74]
fadd dword ptr [esp + 8]
call near ptr __ftol2
mov dword ptr ds:[_ZN6CStats16m_DrivingCounterE], eax
loc_55cbfd:
pop ecx
ret
db 090h
.text ends
end
