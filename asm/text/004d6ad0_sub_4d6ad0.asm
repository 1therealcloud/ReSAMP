.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d6ad0
public loc_4d6ae0
public loc_4d6af1
public loc_4d6af3
.text segment byte public use32 'CODE'
sub_4d6ad0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
push esi
je short loc_4d6af1
mov edx, dword ptr [esp + 0Ch]
loc_4d6ae0:
movzx esi, word ptr [ecx + 02Ah]
db 085h,0F2h ; test edx, esi
lea eax, [ecx - 4]
jne short loc_4d6af3
mov ecx, dword ptr [ecx]
test ecx, ecx
jne short loc_4d6ae0
loc_4d6af1:
xor eax, eax
loc_4d6af3:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
