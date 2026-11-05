.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN16CStreamedScripts37GetStreamedScriptWithThisStartAddressEPh
public loc_470917
public loc_47092b
.text segment byte public use32 'CODE'
_ZN16CStreamedScripts37GetStreamedScriptWithThisStartAddressEPh:
mov edx, dword ptr [esp + 4]
push esi
xor eax, eax
loc_470917:
db 066h,03Dh,052h,00h ; cmp ax, 0x52
jae short loc_47092b
movzx esi, ax
shl esi, 5
cmp dword ptr [esi + ecx*1], edx
je short loc_47092b
inc eax
jmp short loc_470917
loc_47092b:
movzx eax, ax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
