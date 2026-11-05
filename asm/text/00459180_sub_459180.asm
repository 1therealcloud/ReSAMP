.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CPickups29CreatePickupCoorsCloseToCoorsEfffPfS0_S0_:near
public sub_459180
public loc_459191
public loc_45919a
public loc_45919f
public loc_4591a2
.text segment byte public use32 'CODE'
sub_459180:
mov eax, dword ptr [ecx + 014h]
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_45919a
lea esi, [ecx + 4]
lea edx, [ecx + 4]
loc_459191:
test eax, eax
je short loc_45919f
add eax, 030h
jmp short loc_4591a2
loc_45919a:
lea edx, [eax + 030h]
jmp short loc_459191
loc_45919f:
lea eax, [ecx + 4]
loc_4591a2:
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax]
push ecx
mov ecx, dword ptr [esp + 010h]
push ecx
mov ecx, dword ptr [esp + 010h]
push ecx
mov ecx, dword ptr [esi + 8]
push ecx
push edx
push eax
call near ptr _ZN8CPickups29CreatePickupCoorsCloseToCoorsEfffPfS0_S0_
add esp, 018h
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
