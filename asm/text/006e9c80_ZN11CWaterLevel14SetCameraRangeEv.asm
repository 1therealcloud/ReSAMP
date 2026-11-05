.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _ceil:near
extern _floor:near
extern unk_858b8c:byte
extern unk_8d37d0:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c1f950:byte
extern unk_c1f954:byte
extern unk_c1f958:byte
extern unk_c1f95c:byte
public _ZN11CWaterLevel14SetCameraRangeEv
public loc_6e9c8e
public loc_6e9c93
public loc_6e9cc9
public loc_6e9cce
public loc_6e9d04
public loc_6e9d09
public loc_6e9d40
public loc_6e9d45
.text segment byte public use32 'CODE'
_ZN11CWaterLevel14SetCameraRangeEv:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6e9c8e
add eax, 030h
jmp short loc_6e9c93
loc_6e9c8e:
mov eax, offset unk_b6f02c
loc_6e9c93:
fild dword ptr ds:[unk_8d37d0]
sub esp, 8
fsubr dword ptr [eax]
fmul dword ptr ds:[unk_858b8c]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
shl eax, 1
mov dword ptr ds:[unk_c1f95c], eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6e9cc9
add eax, 030h
jmp short loc_6e9cce
loc_6e9cc9:
mov eax, offset unk_b6f02c
loc_6e9cce:
fild dword ptr ds:[unk_8d37d0]
sub esp, 8
fadd dword ptr [eax]
fmul dword ptr ds:[unk_858b8c]
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
shl eax, 1
mov dword ptr ds:[unk_c1f958], eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6e9d04
add eax, 030h
jmp short loc_6e9d09
loc_6e9d04:
mov eax, offset unk_b6f02c
loc_6e9d09:
fild dword ptr ds:[unk_8d37d0]
sub esp, 8
fsubr dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b8c]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
shl eax, 1
mov dword ptr ds:[unk_c1f954], eax
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_6e9d40
add eax, 030h
jmp short loc_6e9d45
loc_6e9d40:
mov eax, offset unk_b6f02c
loc_6e9d45:
fild dword ptr ds:[unk_8d37d0]
sub esp, 8
fadd dword ptr [eax + 4]
fmul dword ptr ds:[unk_858b8c]
fstp qword ptr [esp]
call near ptr _ceil
add esp, 8
call near ptr __ftol2
shl eax, 1
mov dword ptr ds:[unk_c1f950], eax
ret
db 090h
.text ends
end
