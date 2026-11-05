.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87af70:byte
public sub_783707
public loc_78371d
public loc_78372a
.text segment byte public use32 'CODE'
sub_783707:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esi], offset unk_87af70
je short loc_78371d
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_78371d:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_78372a
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_78372a:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
