.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCallToNullWrit:byte
extern sub_7d34f0:near
public sub_7d2be0
public loc_7d2bf1
.text segment byte public use32 'CODE'
sub_7d2be0:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 04Ch]
test eax, eax
je short loc_7d2bf1
mov dword ptr [esp + 4], ecx
jmp eax
loc_7d2bf1:
push offset aCallToNullWrit
push ecx
call near ptr sub_7d34f0
add esp, 8
ret
.text ends
end
