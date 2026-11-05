.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87aed0:byte
public sub_782662
public loc_782678
public loc_782685
.text segment byte public use32 'CODE'
sub_782662:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov dword ptr [esi], offset unk_87aed0
je short loc_782678
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782678:
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_782685
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782685:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
