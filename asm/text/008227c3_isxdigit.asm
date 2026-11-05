.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___isctype_mt:near
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public _isxdigit
public loc_8227d8
public loc_8227f1
.text segment byte public use32 'CODE'
_isxdigit:
call near ptr __getptd
mov eax, dword ptr [eax + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_8227d8
call near ptr ___updatetlocinfo
loc_8227d8:
cmp dword ptr [eax + 028h], 1
jle short loc_8227f1
push 080h
push dword ptr [esp + 8]
push eax
call near ptr ___isctype_mt
add esp, 0Ch
ret
loc_8227f1:
mov eax, dword ptr [eax + 048h]
mov ecx, dword ptr [esp + 4]
movzx eax, byte ptr [eax + ecx*2]
and eax, 080h
ret
.text ends
end
