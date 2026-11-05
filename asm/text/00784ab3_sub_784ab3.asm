.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87b0e0:byte
public sub_784ab3
public loc_784ac9
.text segment byte public use32 'CODE'
sub_784ab3:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
mov dword ptr [esi], offset unk_87b0e0
je short loc_784ac9
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_784ac9:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
