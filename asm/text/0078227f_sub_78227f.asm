.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87aea0:byte
public sub_78227f
public loc_782295
.text segment byte public use32 'CODE'
sub_78227f:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
mov dword ptr [esi], offset unk_87aea0
je short loc_782295
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782295:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
