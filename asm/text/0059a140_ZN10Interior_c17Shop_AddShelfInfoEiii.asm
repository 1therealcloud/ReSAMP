.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity:near
extern __ftol2:near
extern _rand:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_8d0948:byte
public _ZN10Interior_c17Shop_AddShelfInfoEiii
public loc_59a1a4
.text segment byte public use32 'CODE'
_ZN10Interior_c17Shop_AddShelfInfoEiii:
push ecx
cmp dword ptr ds:[unk_8d0948], 1
push esi
mov esi, ecx
jle short loc_59a1a4
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 4], eax
fild dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 03Ch
jle short loc_59a1a4
mov eax, dword ptr [esp + 014h]
fild dword ptr [esp + 010h]
push 0
push eax
sub esp, 8
fstp dword ptr [esp + 4]
mov ecx, esi
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp]
push 8
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
xor eax, eax
inc eax
mov dword ptr ds:[unk_8d0948], eax
pop esi
pop ecx
ret 0Ch
loc_59a1a4:
inc dword ptr ds:[unk_8d0948]
pop esi
pop ecx
ret 0Ch
db 090h
.text ends
end
