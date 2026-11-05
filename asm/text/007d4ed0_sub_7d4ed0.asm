.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d4f78:near
public sub_7d4ed0
public loc_7d4f02
public loc_7d4f12
public loc_7d4f22
public loc_7d4f32
public loc_7d4f42
public loc_7d4f52
public loc_7d4f62
.text segment byte public use32 'CODE'
sub_7d4ed0:
mov eax, dword ptr [esp + 4]
test eax, eax
je near ptr sub_7d4f78
mov eax, dword ptr [esp + 8]
test eax, eax
je near ptr sub_7d4f78
test byte ptr [eax + 8], 4
je near ptr sub_7d4f78
mov ecx, dword ptr [esp + 0Ch]
test ecx, ecx
je short loc_7d4f02
fld dword ptr [eax + 080h]
fstp qword ptr [ecx]
loc_7d4f02:
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
je short loc_7d4f12
fld dword ptr [eax + 084h]
fstp qword ptr [ecx]
loc_7d4f12:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
je short loc_7d4f22
fld dword ptr [eax + 088h]
fstp qword ptr [ecx]
loc_7d4f22:
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_7d4f32
fld dword ptr [eax + 08Ch]
fstp qword ptr [ecx]
loc_7d4f32:
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
je short loc_7d4f42
fld dword ptr [eax + 090h]
fstp qword ptr [ecx]
loc_7d4f42:
mov ecx, dword ptr [esp + 020h]
test ecx, ecx
je short loc_7d4f52
fld dword ptr [eax + 094h]
fstp qword ptr [ecx]
loc_7d4f52:
mov ecx, dword ptr [esp + 024h]
test ecx, ecx
je short loc_7d4f62
fld dword ptr [eax + 098h]
fstp qword ptr [ecx]
loc_7d4f62:
mov ecx, dword ptr [esp + 028h]
test ecx, ecx
db 074h,08h ; je 0x7d4f72
fld dword ptr [eax + 09Ch]
fstp qword ptr [ecx]
.text ends
end
