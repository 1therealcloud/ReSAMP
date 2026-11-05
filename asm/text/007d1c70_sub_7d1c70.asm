.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aSettingGamma0:byte
extern sub_7d3510:near
extern unk_8830c0:byte
public sub_7d1c70
public loc_7d1cb4
.text segment byte public use32 'CODE'
sub_7d1c70:
mov edx, dword ptr [esp + 4]
test edx, edx
je short loc_7d1cb4
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d1cb4
fild dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [eax + 8]
mov dword ptr [eax + 0FCh], ecx
fmul qword ptr ds:[unk_8830c0]
fstp dword ptr [eax + 028h]
or esi, 1
mov dword ptr [eax + 8], esi
pop esi
test ecx, ecx
jne short loc_7d1cb4
push offset aSettingGamma0
push edx
call near ptr sub_7d3510
add esp, 8
loc_7d1cb4:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
