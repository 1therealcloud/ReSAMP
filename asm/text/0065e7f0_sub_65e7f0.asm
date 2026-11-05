.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming10IsVeryBusyEv:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_863244:byte
public sub_65e7f0
public loc_65e844
public loc_65e84d
public loc_65e850
.text segment byte public use32 'CODE'
sub_65e7f0:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
mov ecx, dword ptr [eax + 058Ch]
je short loc_65e844
test ecx, ecx
je short loc_65e844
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
fcomp dword ptr ds:[unk_863244]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je short loc_65e84d
loc_65e844:
call near ptr _ZN10CStreaming10IsVeryBusyEv
test al, al
je short loc_65e850
loc_65e84d:
xor al, al
ret
loc_65e850:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
