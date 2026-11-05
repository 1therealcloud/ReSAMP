.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87af50:byte
public sub_7834d4
public loc_7834ea
public loc_7834f7
public loc_783504
.text segment byte public use32 'CODE'
sub_7834d4:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esi], offset unk_87af50
je short loc_7834ea
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7834ea:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_7834f7
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7834f7:
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_783504
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_783504:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
