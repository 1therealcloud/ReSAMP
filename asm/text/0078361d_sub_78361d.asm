.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87af60:byte
public sub_78361d
public loc_783637
.text segment byte public use32 'CODE'
sub_78361d:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 030h]
test eax, eax
mov dword ptr [esi], offset unk_87af60
je short loc_783637
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
and dword ptr [esi + 030h], 0
loc_783637:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
