.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87af40:byte
public sub_783383
public loc_7833a3
public loc_7833b6
.text segment byte public use32 'CODE'
sub_783383:
push esi
mov esi, ecx
cmp dword ptr [esi + 010h], 5
mov dword ptr [esi], offset unk_87af40
jne short loc_7833a3
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_7833a3
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
and dword ptr [esi + 018h], 0
loc_7833a3:
cmp dword ptr [esi + 010h], 4
jne short loc_7833b6
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_7833b6
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_7833b6:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
