.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87aec0:byte
public sub_7824dd
public loc_7824f3
public loc_782500
public loc_78250d
.text segment byte public use32 'CODE'
sub_7824dd:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov dword ptr [esi], offset unk_87aec0
je short loc_7824f3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7824f3:
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_782500
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782500:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je short loc_78250d
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_78250d:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
