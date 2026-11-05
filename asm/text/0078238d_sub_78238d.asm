.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87aeb0:byte
public sub_78238d
public loc_7823a3
public loc_7823b0
.text segment byte public use32 'CODE'
sub_78238d:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
mov dword ptr [esi], offset unk_87aeb0
je short loc_7823a3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7823a3:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je short loc_7823b0
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7823b0:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
