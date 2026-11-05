.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CMenuSystem13InputGridMenuEh:near
extern _ZN11CMenuSystem17InputStandardMenuEh:near
extern _ZN11CMenuSystem9MenuInUseE:byte
public _ZN11CMenuSystem5InputEh
public loc_5825f3
public loc_5825fc
.text segment byte public use32 'CODE'
_ZN11CMenuSystem5InputEh:
mov ecx, dword ptr [esp + 4]
movzx eax, cl
mov edx, dword ptr [eax*4 + _ZN11CMenuSystem9MenuInUseE]
movzx eax, byte ptr [edx + 040h]
sub eax, 0
je short loc_5825f3
dec eax
jne short loc_5825fc
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN11CMenuSystem13InputGridMenuEh
loc_5825f3:
mov dword ptr [esp + 4], ecx
jmp near ptr _ZN11CMenuSystem17InputStandardMenuEh
loc_5825fc:
ret
db 090h,090h,090h
.text ends
end
