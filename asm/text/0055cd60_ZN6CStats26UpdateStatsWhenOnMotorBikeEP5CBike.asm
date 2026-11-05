.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CStats13m_BikeCounterE:byte
extern _ZN6CStats30DisplayScriptStatUpdateMessageEhjf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern __ftol2:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_858c54:byte
extern unk_863e88:byte
extern unk_863e8c:byte
extern unk_863e90:byte
extern unk_863e94:byte
extern unk_863e98:byte
extern unk_b78f2c:byte
extern unk_b78fb0:byte
public _ZN6CStats26UpdateStatsWhenOnMotorBikeEP5CBike
public loc_55cd78
public loc_55cdc8
public loc_55ce10
public loc_55ce4a
public loc_55ce62
public loc_55ce8d
public loc_55cea1
.text segment byte public use32 'CODE'
_ZN6CStats26UpdateStatsWhenOnMotorBikeEP5CBike:
mov eax, dword ptr ds:[_ZN6CStats13m_BikeCounterE]
fild dword ptr ds:[_ZN6CStats13m_BikeCounterE]
sub esp, 8
test eax, eax
jge short loc_55cd78
fadd dword ptr ds:[unk_858c54]
loc_55cd78:
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fld dword ptr ds:[unk_b78fb0]
fmul dword ptr ds:[unk_858c4c]
db 0D8h,05Ch,024h,00h ; fcomp dword ptr [esp]
fnstsw ax
test ah, 5
jp short loc_55cdc8
mov ecx, dword ptr ds:[unk_b78f2c]
push ecx
push 0E5h
mov dword ptr ds:[_ZN6CStats13m_BikeCounterE], 0
call near ptr _ZN6CStats13IncrementStatEtf
mov edx, dword ptr ds:[unk_b78f2c]
push edx
push 0E5h
push 1
call near ptr _ZN6CStats30DisplayScriptStatUpdateMessageEhjf
add esp, 014h
add esp, 8
ret
loc_55cdc8:
mov ecx, dword ptr [esp + 0Ch]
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
fcom dword ptr ds:[unk_863e90]
fnstsw ax
test ah, 041h
je short loc_55ce62
cmp byte ptr [ecx + 0804h], 3
jae short loc_55ce10
fcom dword ptr ds:[unk_863e98]
fnstsw ax
test ah, 041h
je short loc_55ce62
loc_55ce10:
fcomp dword ptr ds:[unk_863e88]
fnstsw ax
test ah, 041h
jne near ptr loc_55cea1
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_55ce4a
fadd dword ptr ds:[unk_858c54]
loc_55ce4a:
fmul dword ptr ds:[unk_863e8c]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
call near ptr __ftol2
mov dword ptr ds:[_ZN6CStats13m_BikeCounterE], eax
add esp, 8
ret
loc_55ce62:
fstp st(0)
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
test eax, eax
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
jge short loc_55ce8d
fadd dword ptr ds:[unk_858c54]
loc_55ce8d:
fmul dword ptr ds:[unk_863e94]
db 0D8h,044h,024h,00h ; fadd dword ptr [esp]
call near ptr __ftol2
mov dword ptr ds:[_ZN6CStats13m_BikeCounterE], eax
loc_55cea1:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
