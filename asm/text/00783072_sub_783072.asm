.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87af30:byte
public sub_783072
public loc_783088
public loc_783095
public loc_7830a2
.text segment byte public use32 'CODE'
sub_783072:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
mov dword ptr [esi], offset unk_87af30
je short loc_783088
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_783088:
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
je short loc_783095
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_783095:
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_7830a2
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7830a2:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
