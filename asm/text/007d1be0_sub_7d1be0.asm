.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aSettingGamma0:byte
extern sub_7d3510:near
extern unk_859060:byte
extern unk_859ef8:byte
extern unk_8830b8:byte
public sub_7d1be0
public loc_7d1c60
.text segment byte public use32 'CODE'
sub_7d1be0:
mov edx, dword ptr [esp + 4]
sub esp, 8
test edx, edx
je short loc_7d1c60
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_7d1c60
fld qword ptr [esp + 014h]
fstp dword ptr [ecx + 028h]
fld qword ptr [esp + 014h]
fmul qword ptr ds:[unk_8830b8]
fadd qword ptr ds:[unk_859060]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fnstcw word ptr [esp + 010h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov ax, word ptr [esp + 010h]
or ah, 0Ch
mov word ptr [esp + 0Ch], ax
fldcw word ptr [esp + 0Ch]
fistp dword ptr [esp + 4]
fldcw word ptr [esp + 010h]
mov eax, dword ptr [esp + 4]
fld qword ptr [esp + 014h]
fcomp qword ptr ds:[unk_859ef8]
mov dword ptr [ecx + 0FCh], eax
mov eax, dword ptr [ecx + 8]
or al, 1
mov dword ptr [ecx + 8], eax
fnstsw ax
test ah, 044h
jp short loc_7d1c60
push offset aSettingGamma0
push edx
call near ptr sub_7d3510
add esp, 8
loc_7d1c60:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
