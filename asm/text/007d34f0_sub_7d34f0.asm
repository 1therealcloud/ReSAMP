.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _longjmp:near
public sub_7d34f0
public loc_7d3507
.text segment byte public use32 'CODE'
sub_7d34f0:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 040h]
test eax, eax
je short loc_7d3507
mov ecx, dword ptr [esp + 0Ch]
push ecx
push esi
call eax
add esp, 8
loc_7d3507:
push 1
push esi
call near ptr _longjmp
pop esi
.text ends
end
