.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87aee0:byte
public sub_782779
public loc_78278f
.text segment byte public use32 'CODE'
sub_782779:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esi], offset unk_87aee0
je short loc_78278f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_78278f:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
