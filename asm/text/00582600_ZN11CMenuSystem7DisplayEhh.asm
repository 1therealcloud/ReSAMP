.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem15DisplayGridMenuEhh:near
extern _ZN11CMenuSystem19DisplayStandardMenuEhh:near
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem7DisplayEhh
public loc_582623
public loc_58262c
.text segment byte public use32 'CODE'
_ZN11CMenuSystem7DisplayEhh:
mov ecx, dword ptr [esp + 4]
movzx eax, cl
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
movzx eax, byte ptr [edx + 040h]
sub eax, 0
je short loc_582623
dec eax
jne short loc_58262c
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN11CMenuSystem15DisplayGridMenuEhh
loc_582623:
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN11CMenuSystem19DisplayStandardMenuEhh
loc_58262c:
ret
db 090h,090h,090h
.text ends
end
