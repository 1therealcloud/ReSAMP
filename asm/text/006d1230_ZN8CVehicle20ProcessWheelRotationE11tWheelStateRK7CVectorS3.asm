.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_871654:byte
public _ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f
public loc_6d1261
public loc_6d126a
.text segment byte public use32 'CODE'
_ZN8CVehicle20ProcessWheelRotationE11tWheelStateRK7CVectorS3_f:
mov eax, dword ptr [esp + 4]
dec eax
je short loc_6d126a
sub eax, 2
je short loc_6d1261
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fdiv dword ptr [esp + 010h]
fchs
ret 010h
loc_6d1261:
fld dword ptr ds:[fZero]
ret 010h
loc_6d126a:
fld dword ptr ds:[unk_871654]
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
