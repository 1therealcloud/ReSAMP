.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_77f149:near
public sub_77ffab
public loc_77ffc4
.text segment byte public use32 'CODE'
sub_77ffab:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 4]
cmp eax, 1
push esi
lea esi, [eax - 1]
mov dword ptr [ecx + 4], esi
jne short loc_77ffc4
push eax
call near ptr sub_77f149
loc_77ffc4:
mov eax, esi
pop esi
ret 4
.text ends
end
