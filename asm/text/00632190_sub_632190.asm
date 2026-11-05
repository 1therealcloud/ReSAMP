.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_863244:byte
public sub_632190
public loc_6321e7
.text segment byte public use32 'CODE'
sub_632190:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
mov ecx, dword ptr [eax + 058Ch]
je short loc_6321e7
test ecx, ecx
je short loc_6321e7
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
jne short loc_6321e7
xor al, al
ret
loc_6321e7:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
