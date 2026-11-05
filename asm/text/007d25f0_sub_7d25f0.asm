.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d25f0
public loc_7d2624
.text segment byte public use32 'CODE'
sub_7d25f0:
mov ecx, dword ptr [esp + 4]
push esi
test ecx, ecx
je short loc_7d2624
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7d2624
mov esi, dword ptr [ecx + 068h]
mov edx, 0200h
db 085h,0F2h ; test edx, esi
jne short loc_7d2624
mov ecx, dword ptr [esp + 010h]
mov esi, dword ptr [ecx]
mov dword ptr [eax + 03Ch], esi
mov ecx, dword ptr [ecx + 4]
mov dword ptr [eax + 040h], ecx
mov ecx, dword ptr [eax + 8]
or ecx, edx
mov dword ptr [eax + 8], ecx
loc_7d2624:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
