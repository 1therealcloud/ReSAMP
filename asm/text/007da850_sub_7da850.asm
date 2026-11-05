.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCallToNullRead:byte
extern sub_7d34f0:near
public sub_7da850
public loc_7da861
.text segment byte public use32 'CODE'
sub_7da850:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 050h]
test eax, eax
je short loc_7da861
mov dword ptr [esp + 4], ecx
jmp eax
loc_7da861:
push offset aCallToNullRead
push ecx
call near ptr sub_7d34f0
add esp, 8
ret
.text ends
end
