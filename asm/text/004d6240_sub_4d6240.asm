.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern strcasecmp:near
extern sub_4d56f0:near
extern unk_b5f87c:byte
public sub_4d6240
public loc_4d626d
.text segment byte public use32 'CODE'
sub_4d6240:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
push eax
call near ptr sub_4d56f0
add esp, 4
test eax, eax
je short loc_4d626d
mov ecx, dword ptr [esp + 0Ch]
push eax
push ecx
call near ptr strcasecmp
add esp, 8
test eax, eax
jne short loc_4d626d
mov dword ptr ds:[unk_b5f87c], esi
loc_4d626d:
pop esi
ret
db 090h
.text ends
end
