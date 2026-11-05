.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___isctype_mt:near
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public _isalnum
public loc_82288b
public loc_8228a4
.text segment byte public use32 'CODE'
_isalnum:
call near ptr __getptd
mov eax, dword ptr [eax + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_82288b
call near ptr ___updatetlocinfo
loc_82288b:
cmp dword ptr [eax + 028h], 1
jle short loc_8228a4
push 0107h
push dword ptr [esp + 8]
push eax
call near ptr ___isctype_mt
add esp, 0Ch
ret
loc_8228a4:
mov eax, dword ptr [eax + 048h]
mov ecx, dword ptr [esp + 4]
movzx eax, word ptr [eax + ecx*2]
and eax, 0107h
ret
.text ends
end
