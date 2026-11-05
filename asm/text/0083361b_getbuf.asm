.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern unk_c9ac4c:byte
public __getbuf
public loc_833644
public loc_833655
.text segment byte public use32 'CODE'
__getbuf:
inc dword ptr ds:[unk_c9ac4c]
push 01000h
call near ptr _malloc
test eax, eax
pop ecx
mov ecx, dword ptr [esp + 4]
mov dword ptr [ecx + 8], eax
je short loc_833644
or dword ptr [ecx + 0Ch], 8
mov dword ptr [ecx + 018h], 01000h
jmp short loc_833655
loc_833644:
or dword ptr [ecx + 0Ch], 4
lea eax, [ecx + 014h]
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 018h], 2
loc_833655:
mov eax, dword ptr [ecx + 8]
and dword ptr [ecx + 4], 0
mov dword ptr [ecx], eax
ret
.text ends
end
