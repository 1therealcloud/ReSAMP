.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1fa0:near
extern sub_5f2c10:near
public sub_5f3b70
public loc_5f3b85
.text segment byte public use32 'CODE'
sub_5f3b70:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 014h]
sub esp, 030h
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_5f3b85
lea esi, [ecx + 4]
loc_5f3b85:
mov ecx, dword ptr [esp + 03Ch]
fld dword ptr [esi + 8]
lea eax, [esp + 4]
push eax
push ecx
push ecx
fstp dword ptr [esp]
call near ptr sub_5f1fa0
mov edx, dword ptr [esp + 04Ch]
push edx
lea eax, [esp + 014h]
push eax
push esi
call near ptr sub_5f2c10
add esp, 018h
pop esi
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
