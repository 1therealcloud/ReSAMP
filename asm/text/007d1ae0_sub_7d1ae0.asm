.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8830c0:byte
public sub_7d1ae0
public loc_7d1bd1
.text segment byte public use32 'CODE'
sub_7d1ae0:
mov eax, dword ptr [esp + 4]
test eax, eax
je near ptr loc_7d1bd1
mov eax, dword ptr [esp + 8]
test eax, eax
je near ptr loc_7d1bd1
fild dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 0100h], ecx
mov ecx, dword ptr [esp + 014h]
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 080h]
fild dword ptr [esp + 010h]
mov dword ptr [eax + 0108h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 0104h], edx
mov edx, dword ptr [esp + 018h]
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 084h]
fild dword ptr [esp + 014h]
mov dword ptr [eax + 0110h], ecx
mov ecx, dword ptr [esp + 024h]
mov dword ptr [eax + 010Ch], edx
mov edx, dword ptr [esp + 020h]
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 088h]
fild dword ptr [esp + 018h]
mov dword ptr [eax + 0118h], ecx
mov ecx, dword ptr [eax + 8]
mov dword ptr [eax + 0114h], edx
mov edx, dword ptr [esp + 028h]
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 08Ch]
fild dword ptr [esp + 01Ch]
or ecx, 4
mov dword ptr [eax + 011Ch], edx
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 090h]
fild dword ptr [esp + 020h]
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 094h]
fild dword ptr [esp + 024h]
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 098h]
fild dword ptr [esp + 028h]
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 09Ch]
mov dword ptr [eax + 8], ecx
loc_7d1bd1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
